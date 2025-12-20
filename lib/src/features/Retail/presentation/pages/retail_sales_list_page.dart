import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:synclist/src/features/Retail/data/repositories/retail_repository.dart';
import 'package:synclist/src/features/Retail/data/models/list_retail_sales_model.dart';
import 'package:synclist/src/features/Retail/presentation/widgets/retail_sales_filter_modal.dart';

class RetailSalesListPage extends StatefulWidget {
  const RetailSalesListPage({super.key});

  @override
  State<RetailSalesListPage> createState() => _RetailSalesListPageState();
}

class _RetailSalesListPageState extends State<RetailSalesListPage> {
  final TextEditingController _searchController = TextEditingController();
  final RetailRepository _repository = RetailRepository();
  final ScrollController _scrollController = ScrollController();
  Timer? _debounceTimer;
  
  List<ListRetailSalesModel> _sales = [];
  bool _isLoading = true;
  bool _hasError = false;
  String? _errorMessage;
  int _currentPage = 1;
  final int _perPage = 20;
  bool _hasMore = true;
  bool _isLoadingMore = false;
  Map<String, dynamic>? _activeFilters;
  bool _hasSearchText = false;

  @override
  void initState() {
    super.initState();
    _loadSales();
    _searchController.addListener(_onSearchChanged);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    _debounceTimer?.cancel();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    
    if (_scrollController.position.pixels >= 
        _scrollController.position.maxScrollExtent - 200) {
      if (_hasMore && !_isLoadingMore && !_isLoading) {
        _loadSales(loadMore: true);
      }
    }
  }

  void _onSearchChanged() {
    setState(() {
      _hasSearchText = _searchController.text.isNotEmpty;
    });
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      _currentPage = 1;
      _hasMore = true;
      _loadSales();
    });
  }

  Future<void> _loadSales({bool loadMore = false}) async {
    if (loadMore && (!_hasMore || _isLoadingMore)) {
      return;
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
      final searchQuery = _searchController.text.trim();
      // Filters'ı List<String> formatına çevir
      List<String>? filtersList;
      if (_activeFilters != null && _activeFilters!.isNotEmpty) {
        filtersList = [];
        _activeFilters!.forEach((key, value) {
          if (value != null) {
            // Tarih aralığı için özel format
            if (key == 'sale_date_from' || key == 'sale_date_to') {
              filtersList!.add('$key:$value');
            } else {
              filtersList!.add('$key:$value');
            }
          }
        });
      }

      final response = await _repository.getListRetailSales(
        'desc',
        filtersList,
        loadMore ? _currentPage + 1 : _currentPage,
        _perPage,
        searchQuery,
        'sale_date',
      );

      if (response != null && response.success == true) {
        final newSales = response.data ?? [];
        
        setState(() {
          if (loadMore) {
            _sales.addAll(newSales);
            _currentPage++;
            _hasMore = newSales.length == _perPage;
          } else {
            _sales = newSales;
            _currentPage = 1;
            _hasMore = newSales.length == _perPage;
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
          _errorMessage = response?.message ?? 'Satışlar yüklenirken bir hata oluştu';
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _isLoadingMore = false;
        _hasError = true;
        _errorMessage = 'Satışlar yüklenirken bir hata oluştu: ${e.toString()}';
      });
    }
  }

  Future<void> _refreshSales() async {
    _currentPage = 1;
    _hasMore = true;
    await _loadSales();
  }

  Future<void> _showFilterModal() async {
    try {
      final result = await showDialog<Map<String, dynamic>?>(
        context: context,
        barrierDismissible: true,
        barrierColor: Colors.black.withOpacity(0.5),
        builder: (context) {
          return RetailSalesFilterModal(
            initialFilters: _activeFilters,
            availableFilters: null, // TODO: API'den availableFilters çekilecek
          );
        },
      );

      if (result != null) {
        setState(() {
          _activeFilters = result.isEmpty ? null : result;
          _currentPage = 1;
          _hasMore = true;
        });
        await _loadSales();
      }
    } catch (e) {
      print('❌ ERROR in _showFilterModal: $e');
    }
  }

  String _formatCurrency(String amount, String currency) {
    final currencySymbol = currency == 'TRY' ? '₺' : currency == 'USD' ? '\$' : currency == 'EUR' ? '€' : '₺';
    final amountValue = double.tryParse(amount.replaceAll(',', '.')) ?? 0.0;
    return '$currencySymbol${amountValue.toStringAsFixed(2).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';
  }

  String _formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy HH:mm').format(date);
  }

  String _getStatusLabel(String status) {
    switch (status) {
      case 'completed':
        return 'Tamamlandı';
      case 'draft':
        return 'Taslak';
      case 'voided':
        return 'İptal Edildi';
      case 'returned':
        return 'İade Edildi';
      default:
        return status;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'completed':
        return Colors.green;
      case 'draft':
        return Colors.orange;
      case 'voided':
        return Colors.red;
      case 'returned':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),
            
            // Content
            Expanded(
              child: _isLoading && _sales.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : _hasError && _sales.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                              const SizedBox(height: 16),
                              Text(
                                _errorMessage ?? 'Bir hata oluştu',
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                  fontFamily: 'Inter',
                                  letterSpacing: -0.2,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 24),
                              ElevatedButton(
                                onPressed: _refreshSales,
                                child: const Text(
                                  'Tekrar Dene',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    letterSpacing: -0.2,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : _buildSalesList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Geri Butonu
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.arrow_back,
                size: 20,
                color: Colors.grey[600],
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Arama Inputu
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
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
                      onChanged: (value) {
                        setState(() {
                          _hasSearchText = value.isNotEmpty;
                        });
                      },
                      decoration: InputDecoration(
                        hintText: 'Ara',
                        hintStyle: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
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
                        suffixIcon: _hasSearchText
                            ? IconButton(
                                icon: const Icon(Icons.clear, color: Colors.grey, size: 20),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() {
                                    _hasSearchText = false;
                                  });
                                },
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                              )
                            : null,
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
            onTap: _showFilterModal,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: _activeFilters != null && _activeFilters!.isNotEmpty ? Colors.green[100] : Colors.grey[100],
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                Icons.filter_list,
                size: 20,
                color: _activeFilters != null && _activeFilters!.isNotEmpty ? Colors.green[700] : Colors.grey[600],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSalesList() {
    return RefreshIndicator(
      onRefresh: _refreshSales,
      color: const Color(0xFF2E7D32),
      child: _sales.isEmpty
          ? const Center(
              child: Text(
                'Satış bulunamadı',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
            )
          : ListView.separated(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _sales.length + (_hasMore && _isLoadingMore ? 1 : 0),
              separatorBuilder: (context, index) {
                if (index < _sales.length - 1) {
                  return const SizedBox(height: 12);
                }
                return const SizedBox.shrink();
              },
              itemBuilder: (context, index) {
                if (index == _sales.length) {
                  return const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }
                final sale = _sales[index];
                return _buildSaleCard(sale);
              },
            ),
    );
  }

  Widget _buildSaleCard(ListRetailSalesModel sale) {
    return GestureDetector(
      onTap: () {
        context.push('/retail-sale-detail/${sale.id}');
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Sol: Satış Bilgileri
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Satış Numarası
                  Text(
                    sale.saleNumber,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Tarih
                  Text(
                    _formatDate(sale.saleDate),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Müşteri
                  Text(
                    sale.customer.fullName,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
            ),
            
            // Sağ: Tutar ve Durum
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Tutar
                Text(
                  _formatCurrency(sale.totalAmount, sale.currency),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2E7D32),
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 8),
                // Durum Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor(sale.status).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    _getStatusLabel(sale.status),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: _getStatusColor(sale.status),
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
