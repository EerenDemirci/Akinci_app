import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/FastSale/data/models/list_customers_model.dart';
import 'package:synclist/src/features/Customer/presentation/handlers/customer_list_handler.dart';
import 'package:synclist/src/features/Customer/presentation/widgets/financial_transaction_selection_sheet.dart';
import 'package:synclist/src/features/Customer/presentation/widgets/customer_filter_modal.dart';

class CustomerListPage extends StatefulWidget {
  const CustomerListPage({super.key});

  @override
  State<CustomerListPage> createState() => _CustomerListPageState();
}

class _CustomerListPageState extends State<CustomerListPage> {
  final TextEditingController _searchController = TextEditingController();
  final FastSaleRepository _repository = FastSaleRepository();
  final ScrollController _scrollController = ScrollController();
  Timer? _debounceTimer;
  
  List<ListCustomersModel> _customers = [];
  bool _isLoading = true;
  bool _hasError = false;
  String? _errorMessage;
  int _currentPage = 1;
  final int _perPage = 20; // İlk yüklemede daha az müşteri çek
  bool _hasMore = true;
  bool _isLoadingMore = false;
  Map<String, dynamic>? _activeFilters;
  Map<String, dynamic>? _availableFiltersMeta;

  @override
  void initState() {
    super.initState();
    _loadCustomersFromCacheOrAPI();
    _searchController.addListener(_onSearchChanged);
    _scrollController.addListener(_onScroll);
  }
  
  Future<void> _loadCustomersFromCacheOrAPI() async {
    // Önce cache'den yükle (hızlı)
    final cacheExists = await CustomerListHandler.hasCache();
    if (cacheExists && CustomerListHandler.cachedCustomers != null) {
      final cachedCustomers = CustomerListHandler.cachedCustomers!;
      setState(() {
        // İlk 20 müşteriyi göster
        _customers = cachedCustomers.take(_perPage).toList();
        _isLoading = false;
        _hasMore = cachedCustomers.length > _perPage;
        _currentPage = 1;
      });
      
      // Arka planda güncel veriyi çek (async - await etme)
      _loadCustomers(forceRefresh: false);
    } else {
      // Cache yoksa API'den çek
      await _loadCustomers();
    }
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    
    if (_scrollController.position.pixels >= 
        _scrollController.position.maxScrollExtent - 200) {
      // Kullanıcı listenin sonuna yaklaştığında daha fazla yükle
      if (_hasMore && !_isLoadingMore && !_isLoading) {
        _loadCustomers(loadMore: true);
      }
    }
  }

  void _onSearchChanged() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      // Arama yapıldığında ilk sayfadan başla
      _currentPage = 1;
      _hasMore = true;
      _loadCustomers();
    });
  }

  Future<void> _loadCustomers({bool loadMore = false, bool forceRefresh = false}) async {
    if (loadMore && (!_hasMore || _isLoadingMore)) {
      return;
    }

    final searchQuery = _searchController.text.trim();
    
    // Arama yapılıyorsa cache kullanma, direkt API'den çek
    if (searchQuery.isEmpty && !forceRefresh && !loadMore) {
      final cacheExists = await CustomerListHandler.hasCache();
      if (cacheExists && CustomerListHandler.cachedCustomers != null) {
        final cachedCustomers = CustomerListHandler.cachedCustomers!;
        setState(() {
          _customers = cachedCustomers.take(_perPage).toList();
          _isLoading = false;
          _hasMore = cachedCustomers.length > _perPage;
          _currentPage = 1;
        });
        return;
      }
    }

    setState(() {
      if (loadMore) {
        _isLoadingMore = true;
      } else {
        _isLoading = true;
        _hasError = false;
        _errorMessage = null;
      }
    });

    try {
      final response = await _repository.getListCustomers(
        loadMore ? _currentPage + 1 : _currentPage,
        _perPage,
        searchQuery,
        filters: _activeFilters,
      );

      // İlk yüklemede availableFilters'ı sakla
      if (!loadMore && response?.meta != null) {
        // Meta'dan availableFilters'ı al ve Map olarak sakla
        try {
          final meta = response!.meta!;
          _availableFiltersMeta = {
            'availableFilters': meta.availableFilters.map((filter) {
                  // options'ı Map'e çevir
                  final optionsList = filter.options.map((opt) {
                    return {
                      'value': opt.value,
                      'label': opt.label,
                    };
                  }).toList();
                  
                  return {
                    'type': filter.type,
                    'column': filter.column,
                    'label': filter.label,
                    'options': optionsList,
                    'default': filter.availableFilterDefault,
                    'multiple': filter.multiple,
                    'placeholder': filter.placeholder,
                    'selectedValue': filter.selectedValue,
                  };
                }).toList(),
          };
        } catch (e) {
          // Meta parse hatası olursa null bırak
          _availableFiltersMeta = null;
        }
      }

      if (response != null && response.success == true) {
        final newCustomers = response.data ?? [];
        
        // İlk yüklemede ve arama yoksa cache'e kaydet (setState'ten önce)
        if (!loadMore && searchQuery.isEmpty) {
          // İlk 100 müşteriyi cache'e kaydet
          final customersToCache = newCustomers.length <= 100 
              ? newCustomers 
              : newCustomers.take(100).toList();
          await CustomerListHandler.setCache(customersToCache);
        }
        
        setState(() {
          if (loadMore) {
            _customers.addAll(newCustomers);
            _currentPage++;
            _hasMore = newCustomers.length == _perPage;
          } else {
            _customers = newCustomers;
            _currentPage = 1;
            _hasMore = newCustomers.length == _perPage;
          }
          _isLoading = false;
          _isLoadingMore = false;
          _hasError = false;
        });
      } else {
        setState(() {
          _isLoading = false;
          _isLoadingMore = false;
          _hasError = true;
          _errorMessage = response?.message ?? 'Müşteriler yüklenirken bir hata oluştu';
        });
      }
    } catch (e) {
      // Hata durumunda cache varsa onu kullan
      if (searchQuery.isEmpty && !loadMore) {
        final cacheExists = await CustomerListHandler.hasCache();
        if (cacheExists && CustomerListHandler.cachedCustomers != null) {
          final cachedCustomers = CustomerListHandler.cachedCustomers!;
          setState(() {
            _customers = cachedCustomers.take(_perPage).toList();
            _isLoading = false;
            _hasMore = cachedCustomers.length > _perPage;
            _currentPage = 1;
          });
          return;
        }
      }
      
      setState(() {
        _isLoading = false;
        _isLoadingMore = false;
        _hasError = true;
        _errorMessage = 'Bağlantı hatası: ${e.toString()}';
      });
    }
  }

  Future<void> _refreshCustomers() async {
    _currentPage = 1;
    _hasMore = true;
    // Refresh'te cache'i temizle ve API'den çek
    CustomerListHandler.clearCustomerCache();
    await _loadCustomers(forceRefresh: true);
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: _buildSearchBar(),
            ),
            
            // Customer List
            Expanded(
              child: _isLoading && _customers.isEmpty
                  ? _buildLoadingState()
                  : _hasError && _customers.isEmpty
                      ? _buildErrorState()
                      : _customers.isEmpty
                          ? _buildEmptyState()
                          : _buildCustomerList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Row(
      children: [
        // Search Bar
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.search,
                  size: 20,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Müşteri Ara',
                      hintStyle: const TextStyle(
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                      filled: true,
                      fillColor: Colors.transparent,
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                      isDense: true,
                    ),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        // Filter Icon
        GestureDetector(
          onTap: () {
            _showFilterModal();
          },
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: _activeFilters != null && _activeFilters!.isNotEmpty
                  ? const Color(0xFF2E7D32)
                  : Colors.grey[100],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              Icons.filter_list,
              size: 20,
              color: _activeFilters != null && _activeFilters!.isNotEmpty
                  ? Colors.white
                  : Colors.grey[600],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCustomerList() {
    return RefreshIndicator(
      onRefresh: _refreshCustomers,
      child: ListView.separated(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        itemCount: _customers.length + (_hasMore && _isLoadingMore ? 1 : 0),
        separatorBuilder: (context, index) {
          if (index < _customers.length - 1) {
            return const SizedBox(height: 12);
          }
          return const SizedBox.shrink();
        },
        itemBuilder: (context, index) {
          if (index == _customers.length) {
            // Loading indicator for pagination
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
          final customer = _customers[index];
          return _buildCustomerCard(customer);
        },
      ),
    );
  }

  Widget _buildCustomerCard(ListCustomersModel customer) {
    // Balance değerini parse et
    double balance = 0.0;
    final balanceValue = customer.balance.balance;
    if (balanceValue is int) {
      balance = balanceValue.toDouble();
    } else if (balanceValue is String) {
      balance = double.tryParse(balanceValue) ?? 0.0;
    } else if (balanceValue is double) {
      balance = balanceValue;
    }
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Müşteri Adı ve Etiket
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  customer.fullName,
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  customer.typeLabel ?? 'Müşteri',
                  style: const TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 8),
          
          // Bakiye ve Butonlar (Aynı Satırda)
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Bakiye (Sol) - Expanded ile overflow önleniyor, daha fazla alan kaplıyor
              Expanded(
                child: Text(
                  '${balance.toStringAsFixed(2)} ${customer.balance.currency}',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                    fontSize: balance.toStringAsFixed(2).length > 10 ? 16 : 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2E7D32),
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              const SizedBox(width: 8),
              // Butonlar (Sağ, Yan Yana) - Sabit boyut, sağa dayalı
              GestureDetector(
                onTap: () {
                  context.push('/customer-detail/${customer.id}');
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E7D32),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      'İncele',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () {
                  _showFinancialTransactionSelection(customer);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFF2E7D32),
                      width: 1,
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      'Finansal İşlem Yap',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2E7D32),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text(
            'Müşteriler yükleniyor...',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 80,
            color: Colors.red[300],
          ),
          const SizedBox(height: 16),
          Text(
            _errorMessage ?? 'Bir hata oluştu',
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _refreshCustomers,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              foregroundColor: Colors.white,
            ),
            child: const Text('Tekrar Dene'),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    final isSearching = _searchController.text.trim().isNotEmpty;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isSearching ? Icons.person_search_rounded : Icons.person_off,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            isSearching ? 'Arama sonucu bulunamadı' : 'Müşteri bulunamadı',
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
          if (isSearching) ...[
            const SizedBox(height: 8),
            Text(
              'Arama: "${_searchController.text.trim()}"',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showFinancialTransactionSelection(ListCustomersModel customer) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FinancialTransactionSelectionSheet(
        customerId: customer.id,
        customerName: customer.fullName,
      ),
    );
  }

  Future<void> _showFilterModal() async {
    try {
      print('🔍 [CustomerListPage] Filtre modalı açılıyor...');
      print('   Active Filters: $_activeFilters');
      print('   Available Filters Meta: $_availableFiltersMeta');
      
      final result = await showDialog<Map<String, dynamic>?>(
        context: context,
        barrierDismissible: true,
        barrierColor: Colors.black.withOpacity(0.5),
        builder: (context) {
          print('🔍 [CustomerListPage] Modal builder çağrıldı');
          return CustomerFilterModal(
            initialFilters: _activeFilters,
            availableFilters: _availableFiltersMeta,
          );
        },
      );

      print('🔍 [CustomerListPage] Modal kapatıldı, result: $result');

      if (result != null) {
        setState(() {
          _activeFilters = result.isEmpty ? null : result;
          _currentPage = 1;
          _hasMore = true;
        });
        await _loadCustomers(forceRefresh: true);
      }
    } catch (e, stackTrace) {
      print('❌ ERROR in _showFilterModal: $e');
      print('❌ Stack trace: $stackTrace');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Filtre modalı açılırken bir hata oluştu: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}

