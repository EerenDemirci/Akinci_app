import 'dart:async';
import 'package:flutter/material.dart';
import '../../../FastSale/data/models/list_products_model.dart';
import '../../../FastSale/data/repositories/fast_sale_repository.dart';

// Ürün listesi cache mekanizması
class _ProductCache {
  static List<ListProductsModel>? _cachedProducts;
  static bool _isLoading = false;

  static List<ListProductsModel>? get cachedProducts => _cachedProducts;
  
  static bool get hasCache => _cachedProducts != null && _cachedProducts!.isNotEmpty;
  
  static void setCache(List<ListProductsModel> products) {
    _cachedProducts = products;
  }
  
  static void clearCache() {
    _cachedProducts = null;
  }
  
  static bool get isLoading => _isLoading;
  
  static void setLoading(bool loading) {
    _isLoading = loading;
  }
}

class ProductSelectionSheet extends StatefulWidget {
  final void Function(ListProductsModel? product)? onProductSelected;
  final bool forceRefresh; // Cache'i atla ve yeniden yükle

  const ProductSelectionSheet({
    super.key,
    this.onProductSelected,
    this.forceRefresh = false,
  });

  // Cache'i temizle (yeni ürün eklendiğinde çağrılabilir)
  static void clearProductCache() {
    _ProductCache.clearCache();
  }

  @override
  State<ProductSelectionSheet> createState() => _ProductSelectionSheetState();
}

class _ProductSelectionSheetState extends State<ProductSelectionSheet> {
  final TextEditingController _searchController = TextEditingController();
  final FastSaleRepository _repository = FastSaleRepository();
  final ScrollController _scrollController = ScrollController();
  Timer? _debounceTimer;
  
  List<ListProductsModel> _displayedProducts = []; // Gösterilen ürünler (pagination ile)
  bool _isInitialLoading = true; // İlk yükleme durumu
  bool _isLoadingMore = false; // Daha fazla yükleme durumu
  int _currentPage = 1;
  final int _perPage = 20; // İlk yüklemede 20 çek
  bool _hasMore = true;

  @override
  void initState() {
    super.initState();
    // Cache varsa ve forceRefresh false ise cache'den yükle, yoksa API'den çek
    if (!widget.forceRefresh && _ProductCache.hasCache) {
      _loadFromCache();
    } else {
      _loadProducts(); // API'den çek (ilk 20)
    }
    _searchController.addListener(_onSearchChanged);
    _scrollController.addListener(_onScroll);
  }
  
  void _onScroll() {
    if (!_scrollController.hasClients) return;
    
    // Kullanıcı listenin sonuna yaklaştığında daha fazla yükle
    if (_scrollController.position.pixels >= 
        _scrollController.position.maxScrollExtent - 200) {
      if (_hasMore && !_isLoadingMore && !_isInitialLoading) {
        _loadMoreProducts();
      }
    }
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
  
  void _loadFromCache() {
    // Cache'den ilk 20'yi göster
    final cachedProducts = _ProductCache.cachedProducts ?? [];
    setState(() {
      _displayedProducts = cachedProducts.take(_perPage).toList();
      _hasMore = cachedProducts.length > _perPage;
      _isInitialLoading = false;
    });
  }

  void _onSearchChanged() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      // Arama yapıldığında ilk sayfadan başla ve API'den ara
      _currentPage = 1;
      _hasMore = true;
      _loadProducts();
    });
  }

  Future<void> _loadProducts({bool loadMore = false}) async {
    // Eğer başka bir widget yükleme yapıyorsa bekle
    if (_ProductCache.isLoading && !loadMore) {
      await Future.delayed(const Duration(milliseconds: 100));
      if (_ProductCache.hasCache) {
        _loadFromCache();
        return;
      }
    }

    if (!loadMore) {
    _ProductCache.setLoading(true);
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
        if (_ProductCache.hasCache) {
          _loadFromCache();
          _ProductCache.setLoading(false);
          return;
        }
      }

      // API'den ürünleri çek
        final response = await _repository.getListProducts(
          null, // direction
          null, // filters
        loadMore ? _currentPage + 1 : _currentPage,
          _perPage,
        searchQuery, // Arama varsa API'ye gönder
          '', // sort
        );

        if (response != null && response.success == true) {
          final products = response.data ?? [];

        setState(() {
          if (loadMore) {
            _displayedProducts.addAll(products);
            _currentPage++;
        } else {
            _displayedProducts = products;
            _currentPage = 1;
            // Arama yoksa cache'e kaydet (sadece ilk 100'ü)
            if (searchQuery.isEmpty && products.length <= 100) {
              _ProductCache.setCache(products);
            }
          }
          _hasMore = products.length == _perPage;
        _isInitialLoading = false;
          _isLoadingMore = false;
      });
      } else {
        setState(() {
          if (!loadMore) {
            _displayedProducts = [];
          }
          _hasMore = false;
          _isInitialLoading = false;
          _isLoadingMore = false;
        });
      }
    } catch (e) {
      // Hata durumunda cache varsa onu kullan (sadece arama yoksa)
      if (_searchController.text.trim().isEmpty) {
        if (_ProductCache.hasCache && !loadMore) {
          _loadFromCache();
          _ProductCache.setLoading(false);
          return;
        }
      }
      
      setState(() {
        if (!loadMore) {
          _displayedProducts = [];
        }
        _isInitialLoading = false;
        _isLoadingMore = false;
      });
    } finally {
      if (!loadMore) {
      _ProductCache.setLoading(false);
      }
    }
  }
  
  Future<void> _loadMoreProducts() async {
    await _loadProducts(loadMore: true);
  }
  
  void _refreshProducts() {
    // Cache'i temizle ve yeniden yükle
    _ProductCache.clearCache();
    setState(() {
      _isInitialLoading = true;
      _currentPage = 1;
      _hasMore = true;
    });
    _loadProducts();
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
                              'Ürün Seçimi',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF2E7D32),
                                fontFamily: 'Inter',
                                letterSpacing: -0.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                          ],
                        ),
                      ),
                      // Yenile butonu
                      GestureDetector(
                        onTap: _refreshProducts,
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
                      style: const TextStyle(
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Ürün ara...',
                        hintStyle: TextStyle(
                          color: Colors.grey[500],
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                        ),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Icon(
                            Icons.search,
                            color: const Color(0xFF2E7D32),
                            size: 20,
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

                const SizedBox(height: 16),

                // Ürün listesi - Expanded ile tam yüksekliği kullan
                Expanded(
                  child: _buildProductList(),
                ),

                const SizedBox(height: 100),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProductList() {
    if (_isInitialLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: CircularProgressIndicator(),
        ),
      );
    }

    // Arama yapıldıysa ve sonuç boşsa "Ürün bulunamadı" mesajı göster
    final isSearching = _searchController.text.trim().isNotEmpty;
    if (_displayedProducts.isEmpty && !_isLoadingMore) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isSearching ? Icons.search_off : Icons.inventory_2_outlined,
                size: 64,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 16),
              Text(
                isSearching ? 'Arama sonucu bulunamadı' : 'Ürün bulunamadı',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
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
        ),
      );
    }

    return ListView.separated(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      shrinkWrap: false,
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: _displayedProducts.length + (_hasMore && _isLoadingMore ? 1 : 0),
      separatorBuilder: (context, index) {
        if (index < _displayedProducts.length - 1) {
        return const SizedBox(height: 12);
        }
        return const SizedBox.shrink();
      },
      itemBuilder: (context, index) {
        // Loading indicator for pagination
        if (index == _displayedProducts.length) {
          return const Padding(
            padding: EdgeInsets.all(16.0),
            child: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
        
        final product = _displayedProducts[index];
        return _buildProductItem(product);
      },
    );
  }

  Widget _buildProductItem(ListProductsModel product) {
    return GestureDetector(
      onTap: () {
        widget.onProductSelected?.call(product);
        Navigator.of(context).pop();
      },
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
            // Sol: Ürün bilgileri
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Ürün adı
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
                  const SizedBox(height: 4),
                  // SKU ve Barkod
                  if (product.sku != null && product.sku!.isNotEmpty) ...[
                    Text(
                      'SKU: ${product.sku}',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                        fontFamily: 'Inter',
                        letterSpacing: -0.2,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            // Sağ: Fiyat ve KDV
            Row(
              children: [
                // Fiyat bilgisi
                if (product.retailSellingPrice != null) ...[
                  Text(
                    '${product.retailSellingPrice!.toDouble().toStringAsFixed(2)} ₺',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2E7D32),
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

