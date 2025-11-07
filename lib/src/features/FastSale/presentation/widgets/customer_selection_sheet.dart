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
  final ScrollController _scrollController = ScrollController();
  Timer? _debounceTimer;
  
  List<Customer> _displayedCustomers = []; // Gösterilen müşteriler (pagination ile)
  bool _isInitialLoading = true; // İlk yükleme durumu
  bool _isLoadingMore = false; // Daha fazla yükleme durumu
  int _currentPage = 1;
  final int _perPage = 20; // İlk yüklemede 20 çek
  bool _hasMore = true;

  @override
  void initState() {
    super.initState();
    // Cache kontrolü async yapılacak
    _checkCacheAndLoad();
    _searchController.addListener(_onSearchChanged);
    _scrollController.addListener(_onScroll);
  }
  
  void _onScroll() {
    if (!_scrollController.hasClients) return;
    
    // Kullanıcı listenin sonuna yaklaştığında daha fazla yükle
    if (_scrollController.position.pixels >= 
        _scrollController.position.maxScrollExtent - 200) {
      if (_hasMore && !_isLoadingMore && !_isInitialLoading) {
        _loadMoreCustomers();
      }
    }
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
    _loadCustomers(); // API'den çek (ilk 20)
  }
  
  void _loadFromCache() {
    // Cache'den ilk 20'yi göster
    final cachedCustomers = _CustomerCache.cachedCustomers ?? [];
    setState(() {
      _displayedCustomers = cachedCustomers.take(_perPage).toList();
      _hasMore = cachedCustomers.length > _perPage;
      _isInitialLoading = false;
    });
  }

  void _onSearchChanged() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      // Arama yapıldığında ilk sayfadan başla ve API'den ara
      _currentPage = 1;
      _hasMore = true;
      _loadCustomers();
    });
  }

  Future<void> _loadCustomers({bool loadMore = false}) async {
    // Eğer başka bir widget yükleme yapıyorsa bekle
    if (_CustomerCache.isLoading && !loadMore) {
      await Future.delayed(const Duration(milliseconds: 100));
      final hasCache = await _CustomerCache.hasCache();
      if (hasCache) {
        _loadFromCache();
        return;
      }
    }

    if (!loadMore) {
    _CustomerCache.setLoading(true);
    setState(() {
      _isInitialLoading = true;
        _currentPage = 1;
      });
    } else {
      setState(() {
        _isLoadingMore = true;
      });
    }

    try {
      final searchQuery = _searchController.text.trim();
      
      // Arama yapılıyorsa veya loadMore ise API'den çek
      // Arama yoksa ve ilk yükleme ise cache kontrolü yap
      if (searchQuery.isEmpty && !loadMore) {
        final hasCache = await _CustomerCache.hasCache();
        if (hasCache) {
          _loadFromCache();
          _CustomerCache.setLoading(false);
          return;
        }
      }

      // API'den müşterileri çek
        final response = await _repository.getListCustomers(
        loadMore ? _currentPage + 1 : _currentPage,
          _perPage,
        searchQuery, // Arama varsa API'ye gönder
        );

        if (response != null && response.success == true) {
          final customers = response.data ?? [];
          
          // API'den gelen müşterileri Customer objesine çevir
          final newCustomers = customers.map((customerModel) {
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

        setState(() {
          if (loadMore) {
            _displayedCustomers.addAll(newCustomers);
            _currentPage++;
        } else {
            _displayedCustomers = newCustomers;
            _currentPage = 1;
            // Arama yoksa cache'e kaydet (sadece ilk 100'ü)
            if (searchQuery.isEmpty && newCustomers.length <= 100) {
              _CustomerCache.setCache(newCustomers);
            }
          }
          _hasMore = newCustomers.length == _perPage;
        _isInitialLoading = false;
          _isLoadingMore = false;
      });
      } else {
        setState(() {
          if (!loadMore) {
            _displayedCustomers = [];
          }
          _hasMore = false;
          _isInitialLoading = false;
          _isLoadingMore = false;
        });
      }
    } catch (e) {
      // Hata durumunda cache varsa onu kullan (sadece arama yoksa)
      if (_searchController.text.trim().isEmpty) {
        final hasCache = await _CustomerCache.hasCache();
        if (hasCache && !loadMore) {
          _loadFromCache();
          _CustomerCache.setLoading(false);
          return;
        }
      }
      
      setState(() {
        if (!loadMore) {
          _displayedCustomers = [];
        }
        _isInitialLoading = false;
        _isLoadingMore = false;
      });
    } finally {
      if (!loadMore) {
      _CustomerCache.setLoading(false);
      }
    }
  }
  
  Future<void> _loadMoreCustomers() async {
    await _loadCustomers(loadMore: true);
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
    if (_displayedCustomers.isEmpty && !_isLoadingMore) {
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
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      shrinkWrap: false,
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: _displayedCustomers.length + (_hasMore && _isLoadingMore ? 1 : 0),
      separatorBuilder: (context, index) {
        if (index < _displayedCustomers.length - 1) {
        return const SizedBox(height: 12);
        }
        return const SizedBox.shrink();
      },
      itemBuilder: (context, index) {
        // Loading indicator for pagination
        if (index == _displayedCustomers.length) {
          return const Padding(
            padding: EdgeInsets.all(16.0),
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
        
        final customer = _displayedCustomers[index];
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
        _currentPage = 1;
        _hasMore = true;
      });
      await _loadCustomers();
    }
  }
  
  void _refreshCustomers() {
    // Cache'i temizle ve yeniden yükle
    _CustomerCache.clearCache();
    setState(() {
      _isInitialLoading = true;
      _currentPage = 1;
      _hasMore = true;
    });
    _loadCustomers();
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