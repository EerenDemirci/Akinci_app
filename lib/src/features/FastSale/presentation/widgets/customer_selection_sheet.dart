import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../data/repositories/fast_sale_repository.dart';
import '../../../../core/network/config.dart';

class Customer {
  final String id;
  final String name;
  final String? code;
  final double balance;

  const Customer({
    required this.id,
    required this.name,
    this.code,
    required this.balance,
  });
}

// Müşteri listesi cache mekanizması
class _CustomerCache {
  static List<Customer>? _cachedCustomers;
  static bool _isLoading = false;
  static String? _cachedToken; // Cache'i hangi token ile ilişkilendirildiğini tut

  static List<Customer>? get cachedCustomers => _cachedCustomers;
  
  static Future<bool> hasCache() async {
    // Token kontrolü yap - token değiştiyse cache geçersiz
    final currentToken = await Config.storage.read(key: 'access_token');
    // Token değiştiyse veya token yoksa cache'i temizle
    if (currentToken != _cachedToken || currentToken == null) {
      _cachedCustomers = null;
      _cachedToken = null;
      return false;
    }
    return _cachedCustomers != null && _cachedCustomers!.isNotEmpty;
  }
  
  static Future<void> setCache(List<Customer> customers) async {
    final currentToken = await Config.storage.read(key: 'access_token');
    _cachedCustomers = customers;
    _cachedToken = currentToken; // Token'ı kaydet
  }
  
  static void clearCache() {
    _cachedCustomers = null;
    _cachedToken = null;
  }
  
  static bool get isLoading => _isLoading;
  
  static void setLoading(bool loading) {
    _isLoading = loading;
  }
}

class CustomerSelectionSheet extends StatefulWidget {
  final void Function(Customer? customer)? onCustomerSelected;
  final bool forceRefresh; // Cache'i atla ve yeniden yükle

  const CustomerSelectionSheet({
    super.key,
    this.onCustomerSelected,
    this.forceRefresh = false,
  });

  // Cache'i temizle (yeni müşteri eklendiğinde çağrılabilir)
  static void clearCustomerCache() {
    _CustomerCache.clearCache();
  }

  @override
  State<CustomerSelectionSheet> createState() => _CustomerSelectionSheetState();
}

class _CustomerSelectionSheetState extends State<CustomerSelectionSheet> {
  final TextEditingController _searchController = TextEditingController();
  final FastSaleRepository _repository = FastSaleRepository();
  Timer? _debounceTimer;
  
  List<Customer> _allCustomers = []; // Tüm müşteriler (cache)
  List<Customer> _filteredCustomers = []; // Filtrelenmiş müşteriler
  bool _isInitialLoading = true; // İlk yükleme durumu
  final int _perPage = 100; // İlk yüklemede daha fazla çek

  @override
  void initState() {
    super.initState();
    // Cache kontrolü async yapılacak
    _checkCacheAndLoad();
    _searchController.addListener(_onSearchChanged);
  }
  
  Future<void> _checkCacheAndLoad() async {
    // Cache varsa ve forceRefresh false ise cache'den yükle, yoksa API'den çek
    if (!widget.forceRefresh) {
      final hasCache = await _CustomerCache.hasCache();
      if (hasCache) {
        _loadFromCache();
        return;
      }
    }
    _loadAllCustomers(); // API'den çek
  }
  
  void _loadFromCache() {
    setState(() {
      _allCustomers = _CustomerCache.cachedCustomers ?? [];
      _filteredCustomers = _allCustomers;
      _isInitialLoading = false;
    });
  }

  void _onSearchChanged() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      _filterCustomers(); // Yerel filtreleme yap
    });
  }

  void _filterCustomers() {
    final searchQuery = _searchController.text.trim().toLowerCase();
    setState(() {
      if (searchQuery.isEmpty) {
        _filteredCustomers = _allCustomers;
      } else {
        _filteredCustomers = _allCustomers.where((customer) {
          final name = customer.name.toLowerCase();
          final code = customer.code?.toLowerCase() ?? '';
          return name.contains(searchQuery) || code.contains(searchQuery);
        }).toList();
      }
    });
  }

  Future<void> _loadAllCustomers() async {
    // Eğer başka bir widget yükleme yapıyorsa bekle
    if (_CustomerCache.isLoading) {
      // Cache'den yükle veya yükleme bitene kadar bekle
      await Future.delayed(const Duration(milliseconds: 100));
      final hasCache = await _CustomerCache.hasCache();
      if (hasCache) {
        _loadFromCache();
        return;
      }
    }

    _CustomerCache.setLoading(true);
    setState(() {
      _isInitialLoading = true;
    });

    try {
      // Tüm müşterileri çekmek için sayfa sayfa yükle
      List<Customer> allCustomersList = [];
      int page = 1;
      bool hasMore = true;

      while (hasMore) {
        final response = await _repository.getListCustomers(
          page,
          _perPage,
          '', // İlk yüklemede search boş - tüm müşterileri çek
        );

        if (response != null && response.success == true) {
          final customers = response.data ?? [];
          
          // API'den gelen müşterileri Customer objesine çevir
          final newCustomers = customers.map((customerModel) {
            // balance dynamic olabilir (int veya String)
            final balanceValue = customerModel.balance.balance;
            double balance = 0.0;
            if (balanceValue is int) {
              balance = balanceValue.toDouble();
            } else if (balanceValue is String) {
              balance = double.tryParse(balanceValue) ?? 0.0;
            } else if (balanceValue is double) {
              balance = balanceValue;
            }
            return Customer(
              id: customerModel.id.toString(),
              name: customerModel.fullName,
              code: '#${customerModel.id}',
              balance: balance,
            );
          }).toList();

          allCustomersList.addAll(newCustomers);
          hasMore = newCustomers.length == _perPage;
          page++;
        } else {
          hasMore = false;
        }
      }

      // Cache'e kaydet
      _CustomerCache.setCache(allCustomersList);

      setState(() {
        _allCustomers = allCustomersList;
        _filteredCustomers = allCustomersList;
        _isInitialLoading = false;
      });
    } catch (e) {
      // Hata durumunda cache varsa onu kullan
      final hasCache = await _CustomerCache.hasCache();
      if (hasCache) {
        _loadFromCache();
      } else {
        // Cache yoksa boş liste göster
        setState(() {
          _allCustomers = [];
          _filteredCustomers = [];
          _isInitialLoading = false;
        });
      }
    } finally {
      _CustomerCache.setLoading(false);
    }
  }

  Widget _buildCustomerList() {
    if (_isInitialLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: CircularProgressIndicator(),
        ),
      );
    }

    // Arama yapıldıysa ve sonuç boşsa "Müşteri bulunamadı" mesajı göster
    final isSearching = _searchController.text.trim().isNotEmpty;
    if (_filteredCustomers.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isSearching ? Icons.person_search_rounded : Icons.person_off,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                isSearching ? 'Arama sonucu bulunamadı' : 'Müşteri bulunamadı',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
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
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      shrinkWrap: false,
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: _filteredCustomers.length,
      separatorBuilder: (context, index) {
        if (index == _filteredCustomers.length - 1) return const SizedBox.shrink();
        return const SizedBox(height: 12);
      },
      itemBuilder: (context, index) {
        final customer = _filteredCustomers[index];
        return _CustomerTile(
          customer: customer,
          onTap: () {
            widget.onCustomerSelected?.call(customer);
            Navigator.of(context).pop();
          },
        );
      },
    );
  }

  void _showNewCustomerDialog() async {
    // Yeni müşteri ekleme sayfasına git
    final result = await Navigator.of(context).pushNamed('/add-customer');
    
    // Eğer yeni müşteri eklendiyse (result true dönerse), cache'i temizle ve yeniden yükle
    if (result == true) {
      _CustomerCache.clearCache();
      setState(() {
        _isInitialLoading = true;
      });
      await _loadAllCustomers();
    }
  }
  
  void _refreshCustomers() {
    // Cache'i temizle ve yeniden yükle
    _CustomerCache.clearCache();
    setState(() {
      _isInitialLoading = true;
    });
    _loadAllCustomers();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Ekran yüksekliğinin maksimum %75'ini kullan (daha güvenli)
        final screenHeight = MediaQuery.of(context).size.height;
        final maxHeight = screenHeight * 0.75;
        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: maxHeight,
            minHeight: 0,
          ),
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Drag handle
                Container(
                  margin: const EdgeInsets.only(top: 12, bottom: 8),
                  width: 48,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),

                // Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Müşteri Seçimi',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2E7D32),
                              ),
                            ),
                            const SizedBox(height: 4),
                          ],
                        ),
                      ),
                      // Yenile butonu
                      GestureDetector(
                        onTap: _refreshCustomers,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.refresh,
                            color: const Color(0xFF2E7D32),
                            size: 24,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Kapatma butonu - yeşil X
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.close,
                            color: const Color(0xFF2E7D32),
                            size: 24,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Arama çubuğu
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: Colors.grey[300]!,
                        width: 1,
                      ),
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Müşteri ara...',
                        hintStyle: TextStyle(color: Colors.grey[500]),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(12),
                          child: SvgPicture.asset(
                            'assets/icons/search.svg',
                            width: 18,
                            height: 18,
                            colorFilter: const ColorFilter.mode(
                              Color(0xFF2E7D32),
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(25),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Yeni Müşteri Ekle butonu
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: GestureDetector(
                    onTap: _showNewCustomerDialog,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: Colors.grey[300]!,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.person_add,
                            color: const Color(0xFF2E7D32),
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Yeni Müşteri Ekle',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF2E7D32),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Müşteri listesi - Expanded ile tam yüksekliği kullan
                Expanded(
                  child: _buildCustomerList(),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CustomerTile extends StatelessWidget {
  final Customer customer;
  final VoidCallback onTap;

  const _CustomerTile({
    required this.customer,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Sol: Müşteri bilgileri
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Müşteri adı
                  Text(
                    customer.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Müşteri ID
                  Text(
                    customer.code ?? '#${customer.id}',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            // Sağ: Para tutarı ve üç nokta
            Row(
              children: [
                // Para tutarı - yeşil
                Text(
                  '${customer.balance.toStringAsFixed(2)} ₺',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2E7D32),
                  ),
                ),
                const SizedBox(width: 12),
                // Üç nokta menü ikonu
                Icon(
                  Icons.more_vert,
                  size: 20,
                  color: Colors.grey[600],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}