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
  Timer? _debounceTimer;
  
  List<ListProductsModel> _allProducts = []; // Tüm ürünler (cache)
  List<ListProductsModel> _filteredProducts = []; // Filtrelenmiş ürünler
  bool _isInitialLoading = true; // İlk yükleme durumu
  final int _perPage = 100; // İlk yüklemede daha fazla çek

  @override
  void initState() {
    super.initState();
    // Cache varsa ve forceRefresh false ise cache'den yükle, yoksa API'den çek
    if (!widget.forceRefresh && _ProductCache.hasCache) {
      _loadFromCache();
    } else {
      _loadAllProducts(); // API'den çek
    }
    _searchController.addListener(_onSearchChanged);
  }
  
  @override
  void dispose() {
    _debounceTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }
  
  void _loadFromCache() {
    setState(() {
      _allProducts = _ProductCache.cachedProducts ?? [];
      _filteredProducts = _allProducts;
      _isInitialLoading = false;
    });
  }

  void _onSearchChanged() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      _filterProducts(); // Yerel filtreleme yap
    });
  }

  void _filterProducts() {
    final query = _searchController.text.toLowerCase().trim();
    
    if (query.isEmpty) {
      setState(() {
        _filteredProducts = _allProducts;
      });
      return;
    }

    setState(() {
      _filteredProducts = _allProducts.where((product) {
        final name = product.name.toLowerCase();
        final sku = product.sku?.toLowerCase() ?? '';
        final barcode = product.barcode?.toLowerCase() ?? '';
        
        return name.contains(query) ||
            sku.contains(query) ||
            barcode.contains(query);
      }).toList();
    });
  }

  Future<void> _loadAllProducts() async {
    // Eğer başka bir widget yükleme yapıyorsa bekle
    if (_ProductCache.isLoading) {
      // Cache'den yükle veya yükleme bitene kadar bekle
      await Future.delayed(const Duration(milliseconds: 100));
      if (_ProductCache.hasCache) {
        _loadFromCache();
        return;
      }
    }

    _ProductCache.setLoading(true);
    setState(() {
      _isInitialLoading = true;
    });

    try {
      // Tüm ürünleri çekmek için sayfa sayfa yükle
      List<ListProductsModel> allProductsList = [];
      int page = 1;
      bool hasMore = true;

      while (hasMore) {
        final response = await _repository.getListProducts(
          null, // direction
          null, // filters
          page,
          _perPage,
          '', // İlk yüklemede search boş - tüm ürünleri çek
          '', // sort
        );

        if (response != null && response.success == true) {
          final products = response.data ?? [];
          allProductsList.addAll(products);
          hasMore = products.length == _perPage;
          page++;
        } else {
          hasMore = false;
        }
      }

      // Cache'e kaydet
      _ProductCache.setCache(allProductsList);

      setState(() {
        _allProducts = allProductsList;
        _filteredProducts = allProductsList;
        _isInitialLoading = false;
      });
    } catch (e) {
      // Hata durumunda cache varsa onu kullan
      if (_ProductCache.hasCache) {
        _loadFromCache();
      } else {
        // Cache yoksa boş liste göster
        setState(() {
          _allProducts = [];
          _filteredProducts = [];
          _isInitialLoading = false;
        });
      }
    } finally {
      _ProductCache.setLoading(false);
    }
  }
  
  void _refreshProducts() {
    // Cache'i temizle ve yeniden yükle
    _ProductCache.clearCache();
    setState(() {
      _isInitialLoading = true;
    });
    _loadAllProducts();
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
                      decoration: InputDecoration(
                        hintText: 'Ürün ara...',
                        hintStyle: TextStyle(color: Colors.grey[500]),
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

                const SizedBox(height: 20),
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
    if (_filteredProducts.isEmpty) {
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
      itemCount: _filteredProducts.length,
      separatorBuilder: (context, index) {
        if (index == _filteredProducts.length - 1) return const SizedBox.shrink();
        return const SizedBox(height: 12);
      },
      itemBuilder: (context, index) {
        final product = _filteredProducts[index];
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
                    ),
                  ),
                  const SizedBox(width: 12),
                ],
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

