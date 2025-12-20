import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/FastSale/data/models/list_products_model.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/fastSaleBloc/handler/get_list_handler.dart';
import 'package:synclist/src/features/Product/presentation/widgets/product_filter_modal.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  final TextEditingController _searchController = TextEditingController();
  final FastSaleRepository _repository = FastSaleRepository();
  final ScrollController _scrollController = ScrollController();
  Timer? _debounceTimer;
  
  List<ListProductsModel> _products = [];
  bool _isLoading = true;
  bool _hasError = false;
  String? _errorMessage;
  int _currentPage = 1;
  final int _perPage = 20; // İlk yüklemede daha az ürün çek
  bool _hasMore = true;
  bool _isLoadingMore = false;
  Map<String, dynamic>? _activeFilters;
  Map<String, dynamic>? _availableFiltersMeta;

  @override
  void initState() {
    super.initState();
    _loadProductsFromCacheOrAPI();
    _searchController.addListener(_onSearchChanged);
    _scrollController.addListener(_onScroll);
  }
  
  Future<void> _loadProductsFromCacheOrAPI() async {
    // Önce cache'den yükle (hızlı)
    final cacheExists = await GetListHandler.hasCache();
    if (cacheExists && GetListHandler.cachedProducts != null) {
      final cachedProducts = GetListHandler.cachedProducts!;
      setState(() {
        // İlk 20 ürünü göster
        _products = cachedProducts.take(_perPage).toList();
        _isLoading = false;
        _hasMore = cachedProducts.length > _perPage;
        _currentPage = 1;
      });
      
      // Arka planda güncel veriyi çek (async - await etme)
      _loadProducts(forceRefresh: false);
    } else {
      // Cache yoksa API'den çek
      await _loadProducts();
    }
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    
    if (_scrollController.position.pixels >= 
        _scrollController.position.maxScrollExtent - 200) {
      // Kullanıcı listenin sonuna yaklaştığında daha fazla yükle
      if (_hasMore && !_isLoadingMore && !_isLoading) {
        _loadProducts(loadMore: true);
      }
    }
  }

  void _onSearchChanged() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      // Arama yapıldığında ilk sayfadan başla
      _currentPage = 1;
      _hasMore = true;
      _loadProducts();
    });
  }

  Future<void> _loadProducts({bool loadMore = false, bool forceRefresh = false}) async {
    if (loadMore && (!_hasMore || _isLoadingMore)) {
      return;
    }

    final searchQuery = _searchController.text.trim();
    
    // Arama yapılıyorsa cache kullanma, direkt API'den çek
    if (searchQuery.isEmpty && !forceRefresh && !loadMore) {
      final cacheExists = await GetListHandler.hasCache();
      if (cacheExists && GetListHandler.cachedProducts != null) {
        final cachedProducts = GetListHandler.cachedProducts!;
        setState(() {
          _products = cachedProducts.take(_perPage).toList();
          _isLoading = false;
          _hasMore = cachedProducts.length > _perPage;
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
      final response = await _repository.getListProducts(
        null, // direction
        null, // filters (eski parametre)
        loadMore ? _currentPage + 1 : _currentPage,
        _perPage,
        searchQuery,
        'name', // sort
        filterMap: _activeFilters, // Yeni filtre parametresi
      );

      // İlk yüklemede availableFilters'ı sakla
      if (!loadMore && response?.meta != null) {
        try {
          final meta = response!.meta!;
          _availableFiltersMeta = {
            'availableFilters': meta.availableFilters.map((filter) {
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
          _availableFiltersMeta = null;
        }
      }

      if (response != null && response.success == true) {
        final newProducts = response.data ?? [];
        
        setState(() {
          if (loadMore) {
            _products.addAll(newProducts);
            _currentPage++;
            _hasMore = newProducts.length == _perPage;
          } else {
            _products = newProducts;
            _currentPage = 1;
            _hasMore = newProducts.length == _perPage;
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
          _errorMessage = response?.message ?? 'Ürünler yüklenirken bir hata oluştu';
        });
      }
    } catch (e) {
      // Hata durumunda cache varsa onu kullan
      if (searchQuery.isEmpty && !loadMore) {
        final cacheExists = await GetListHandler.hasCache();
        if (cacheExists && GetListHandler.cachedProducts != null) {
          final cachedProducts = GetListHandler.cachedProducts!;
          setState(() {
            _products = cachedProducts.take(_perPage).toList();
            _isLoading = false;
            _hasMore = cachedProducts.length > _perPage;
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

  Future<void> _refreshProducts() async {
    _currentPage = 1;
    _hasMore = true;
    // Refresh'te cache'i temizle ve API'den çek
    GetListHandler.clearProductCache();
    await _loadProducts(forceRefresh: true);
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
            const SizedBox(height: 16),
            
            // Search Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: _buildSearchBar(),
            ),
            
            const SizedBox(height: 16),
            
            // Ürün Listesi
            Expanded(
              child: _isLoading && _products.isEmpty
                  ? _buildLoadingState()
                  : _hasError && _products.isEmpty
                      ? _buildErrorState()
                      : _products.isEmpty
                          ? _buildEmptyState()
                          : _buildProductList(),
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
                      isDense: true,
                    ),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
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
    );
  }

  Widget _buildProductList() {
    return RefreshIndicator(
      onRefresh: _refreshProducts,
      child: ListView.separated(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _products.length + (_hasMore && _isLoadingMore ? 1 : 0),
        separatorBuilder: (context, index) {
          if (index < _products.length - 1) {
            return const SizedBox(height: 12);
          }
          return const SizedBox.shrink();
        },
        itemBuilder: (context, index) {
          if (index == _products.length) {
            // Loading indicator for pagination
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }
          final product = _products[index];
          return _buildProductCard(product);
        },
      ),
    );
  }

  Widget _buildProductCard(ListProductsModel product) {
    // Fiyatları parse et (direkt TL cinsinde geliyor)
    final retailPrice = (product.retailSellingPrice ?? 0).toDouble();
    final quantity = product.stockQuantity ?? 0;
    final code = product.sku ?? product.barcode ?? '-';
    final retailCurrencySymbol = product.retailCurrency?.symbol ?? '₺';
    
    // Fiyat formatı: 2 ondalık basamak ile
    String formatPrice(double price) {
      return price.toStringAsFixed(2);
    }
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sol Taraf - Ürün Bilgileri
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Ürün Adı
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
                
                const SizedBox(height: 8),
                
                // Miktar ve Kod
                Row(
                  children: [
                    Text(
                      '$quantity Adet',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[700],
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Ürün Kodu (Pill)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        code,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[700],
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
          
          const SizedBox(width: 16),
          
          // Sağ Taraf - Fiyatlar ve Buton
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Perakende Fiyatı
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Perakende',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[600],
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$retailCurrencySymbol${formatPrice(retailPrice)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E7D32),
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 8),
              
                // İncele Butonu
              GestureDetector(
                onTap: () {
                  context.go('/product-detail/${product.id.toString()}');
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E7D32),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'İncele',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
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
            'Ürünler yükleniyor...',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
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
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _refreshProducts,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              foregroundColor: Colors.white,
            ),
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
    );
  }

  Widget _buildEmptyState() {
    final isSearching = _searchController.text.trim().isNotEmpty;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            isSearching ? Icons.search_off : Icons.inventory_2_outlined,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            isSearching ? 'Arama sonucu bulunamadı' : 'Ürün bulunamadı',
            style: const TextStyle(
              fontSize: 16,
              color: Colors.grey,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          if (isSearching) ...[
            const SizedBox(height: 8),
            Text(
              'Arama: "${_searchController.text.trim()}"',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _showFilterModal() async {
    try {
      print('🔍 [ProductListPage] Filtre modalı açılıyor...');
      print('   Active Filters: $_activeFilters');
      print('   Available Filters Meta: $_availableFiltersMeta');
      
      final result = await showDialog<Map<String, dynamic>?>(
        context: context,
        barrierDismissible: true,
        barrierColor: Colors.black.withOpacity(0.5),
        builder: (context) {
          print('🔍 [ProductListPage] Modal builder çağrıldı');
          return ProductFilterModal(
            initialFilters: _activeFilters,
            availableFilters: _availableFiltersMeta,
          );
        },
      );

      print('🔍 [ProductListPage] Modal kapatıldı, result: $result');

      if (result != null) {
        setState(() {
          _activeFilters = result.isEmpty ? null : result;
          _currentPage = 1;
          _hasMore = true;
        });
        await _loadProducts(forceRefresh: true);
      }
    } catch (e, stackTrace) {
      print('❌ ERROR in _showFilterModal: $e');
      print('❌ Stack trace: $stackTrace');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Filtre modalı açılırken bir hata oluştu: ${e.toString()}',
              style: const TextStyle(
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
