import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../Blocs/fastSaleBloc/fastsale_bloc.dart';
import '../Blocs/fastSaleBloc/handler/get_list_handler.dart';
import '../../data/models/list_products_model.dart' show ListProductsModel, AvailableFilter;
import '../../data/repositories/fast_sale_repository.dart';
import '../widgets/product_filter_sheet.dart';

class FastSalePage extends StatefulWidget {
  const FastSalePage({super.key});

  @override
  State<FastSalePage> createState() => _FastSalePageState();
}

class _FastSalePageState extends State<FastSalePage> with WidgetsBindingObserver {
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _barcodeController = TextEditingController();
  Timer? _debounceTimer;
  final int _perPage = 50;
  final FastSaleRepository _repository = FastSaleRepository();
  DateTime? _lastLoadTime; // Son yükleme zamanı
  bool _isFirstLoad = true; // İlk yükleme kontrolü

  // Sepet (dinamik - her ürün için miktar)
  final Map<int, int> _selectedQuantities = {}; // productId -> quantity (sepet)
  
  // Filtreleme
  List<String>? _currentFilters;
  List<AvailableFilter> _availableFilters = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    
    // Sayfa açıldığında ürünleri yükle (cache varsa cache'den, yoksa API'den)
    _loadProducts();
    
    // Filtreleri yükle
    _loadFilters();
    
    // Arama için debounce ekle
    _searchController.addListener(_onSearchChanged);
  }
  
  Future<void> _loadFilters() async {
    try {
      final result = await _repository.getListProducts(null, null, 1, 1, '', 'name');
      if (result?.meta != null) {
        // Meta'yı JSON'a çevirip list_products_model.dart'taki Meta türüne parse et
        try {
          final metaJson = jsonEncode(result!.meta);
          final metaMap = jsonDecode(metaJson) as Map<String, dynamic>;
          
          // availableFilters'ı parse et
          if (metaMap['availableFilters'] != null && metaMap['availableFilters'] is List) {
            final filtersList = (metaMap['availableFilters'] as List).map((filter) {
              if (filter is Map<String, dynamic>) {
                return AvailableFilter.fromJson(filter);
              }
              return AvailableFilter.fromJson(filter as Map<String, dynamic>);
            }).toList();
            
            if (filtersList.isNotEmpty && mounted) {
              setState(() {
                _availableFilters = filtersList;
              });
            }
          }
        } catch (e) {
          print('Meta parse hatası: $e');
        }
      }
    } catch (e) {
      print('Filtreler yüklenirken hata: $e');
    }
  }
  
  void _loadProducts({bool forceRefresh = false, List<String>? filters}) {
    // Eğer sayfa yenileme isteniyorsa cache'i temizle
    if (forceRefresh) {
      GetListHandler.clearProductCache();
    }
    
    _lastLoadTime = DateTime.now();
    
    // Filtreleri güncelle
    if (filters != null) {
      _currentFilters = filters;
    }
    
    context.read<FastsaleBloc>().add(
      FastsaleEvent.getListProducts(
        null, // direction
        _currentFilters, // filters
        1, // page
        50, // perPage
        '', // search
        'name', // sort
      ),
    );
  }
  
  void _showFilterModal() async {
    // Basit: Sadece modalı göster, filtreler yoksa boş göster
    if (!mounted) return;
    
    await showModalBottomSheet<List<String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ProductFilterSheet(
        availableFilters: _availableFilters.isEmpty ? null : _availableFilters,
        currentFilters: _currentFilters,
        onApplyFilters: (filters) {
          _loadProducts(filters: filters);
        },
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _debounceTimer?.cancel();
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _barcodeController.dispose();
    super.dispose();
  }
  
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Uygulama tekrar foreground'a geldiğinde ve son yüklemeden 5 saniye geçmişse ürünleri yenile
    if (state == AppLifecycleState.resumed && _lastLoadTime != null && !_isFirstLoad) {
      final timeSinceLastLoad = DateTime.now().difference(_lastLoadTime!);
      if (timeSinceLastLoad.inSeconds > 5) {
        _loadProducts(forceRefresh: true);
      }
    }
  }
  
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // İlk yükleme tamamlandığında işaretle
    if (_isFirstLoad) {
      _isFirstLoad = false;
    }
  }

  void _onSearchChanged() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      final searchQuery = _searchController.text.trim();
      // Yerel filtreleme için bloc'a event gönder
      // Handler yerel filtreleme yapacak
      context.read<FastsaleBloc>().add(
            FastsaleEvent.getListProducts(
              null, // direction
              null, // filters
              1, // page
              _perPage, // perPage
              searchQuery, // search - handler bunu yerel filtreleme için kullanacak
              'name', // sort
            ),
          );
    });
  }

  int _getCartItemCount() {
    // Sepet toplam ürün sayısı (_selectedQuantities'ten hesaplanıyor)
    return _selectedQuantities.values.fold(0, (sum, qty) => sum + qty);
  }

  double _getCartTotal(List<ListProductsModel> products) {
    // Sepet toplam fiyatı (_selectedQuantities'ten hesaplanıyor)
    double total = 0.0;
    _selectedQuantities.forEach((productId, quantity) {
      if (quantity > 0) {
        try {
          final product = products.firstWhere((p) => p.id == productId);
          // Fiyat direkt TL cinsinde geliyor (int olarak)
          final price = (product.retailSellingPrice ?? 0).toDouble();
          total += price * quantity;
        } catch (e) {
          // Ürün bulunamadı, atla
        }
      }
    });
    return total;
  }

  void _addToCart(int productId) {
    // Sepete ekle - 1 adet ekler
    setState(() {
      final current = _selectedQuantities[productId] ?? 0;
      if (current == 0) {
        _selectedQuantities[productId] = 1;
      }
    });
  }

  void _removeFromCart(int productId) {
    // Sepetten çıkar - tüm miktarı sıfırlar
    setState(() {
      _selectedQuantities[productId] = 0;
    });
  }

  void _increaseQuantity(int productId) {
    // Miktarı artır - sepet anlık güncellenir
    setState(() {
      final current = _selectedQuantities[productId] ?? 0;
      _selectedQuantities[productId] = current + 1;
    });
  }

  void _decreaseQuantity(int productId) {
    // Miktarı azalt - sepet anlık güncellenir
    setState(() {
      final current = _selectedQuantities[productId] ?? 0;
      if (current > 0) {
        _selectedQuantities[productId] = current - 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<FastsaleBloc, FastsaleState>(
          builder: (context, state) {
            return Column(
          children: [
            // Arama çubuğu ve butonlar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Arama çubuğu
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Ürün arayın veya barkod girin...',
                          hintStyle: TextStyle(color: Colors.grey[500]),
                          filled: true,
                          fillColor: Colors.white,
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
                            vertical: 8,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // İki buton
                  Row(
                    children: [
                      // Barkod Okut
                      Expanded(
                        child: GestureDetector(
                          onTap: () => _showBarcodeDialog(),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  'assets/icons/barcode.svg',
                                  width: 18,
                                  height: 18,
                                  colorFilter: const ColorFilter.mode(
                                    Color(0xFF2E7D32),
                                    BlendMode.srcIn,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Text(
                                  'Barkod Okut',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    height: 1.5,
                                    letterSpacing: -0.2,
                                    color: Color(0xFF2E7D32),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Ürün Filtrele
                      Expanded(
                        child: GestureDetector(
                          onTap: _showFilterModal,
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  'assets/icons/filter.svg',
                                  width: 18,
                                  height: 18,
                                  colorFilter: const ColorFilter.mode(
                                    Color(0xFF2E7D32),
                                    BlendMode.srcIn,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Text(
                                  'Ürün Filtrele',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF2E7D32),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Sepet özeti barı
                  GestureDetector(
                    onTap: () async {
                      final products = state.maybeWhen(
                        loaded: (products, allProducts) => products,
                        orElse: () => <ListProductsModel>[],
                      );
                      // Sepet sayfasına git ve result'ı bekle
                      final result = await context.push<Map<int, int>>('/cart', extra: {
                        'cartItems': _selectedQuantities,
                        'products': products,
                      });
                      // Sepet sayfasından dönen güncellenmiş miktarları al
                      if (result != null) {
                        setState(() {
                          _selectedQuantities.clear();
                          _selectedQuantities.addAll(result);
                        });
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E7D32),
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Sol: Sepet ikonu ve ürün sayısı
                          Row(
                            children: [
                              const Icon(
                                Icons.shopping_cart,
                                color: Colors.white,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '${_getCartItemCount()} Ürün',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  height: 1.5,
                                  letterSpacing: -0.2,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          // Sağ: Toplam ve ok ikonu
                          Row(
                            children: [
                              Text(
                                'Toplam: ₺${_getCartTotal(state.maybeWhen(loaded: (products, allProducts) => products, orElse: () => [])).toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  height: 1.5,
                                  letterSpacing: -0.2,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.white,
                                size: 16,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Ürün listesi
            Expanded(
              child: state.when(
                loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),
                error: (message) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        message,
                        style: TextStyle(color: Colors.red[600]),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          context.read<FastsaleBloc>().add(
                                const FastsaleEvent.getListProducts(
                                  null,
                                  null,
                                  1,
                                  50,
                                  '',
                                  'name',
                                ),
                              );
                        },
                        child: const Text('Yeniden Dene'),
                      ),
                    ],
                  ),
                ),
                loaded: (products, allProducts) {
                  // Arama yapıldıysa ve sonuç boşsa "Ürün bulunamadı" mesajı göster
                  final isSearching = _searchController.text.trim().isNotEmpty;
                  if (products.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 64,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            isSearching ? 'Arama sonucu bulunamadı' : 'Ürün bulunamadı',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 16,
                              height: 1.2,
                              letterSpacing: 0.3,
                            ),
                          ),
                          if (isSearching) ...[
                            const SizedBox(height: 8),
                            Text(
                              'Arama: "${_searchController.text.trim()}"',
                              style: TextStyle(
                                color: Colors.grey[500],
                                fontSize: 14,
                                height: 1.5,
                                letterSpacing: -0.2,
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  }
                  return RefreshIndicator(
                    onRefresh: () async {
                      // Cache'i temizle ve ürünleri yeniden yükle
                      _loadProducts(forceRefresh: true);
                      // Yükleme işleminin tamamlanması için kısa bir bekleme
                      await Future.delayed(const Duration(milliseconds: 500));
                    },
                    color: const Color(0xFF2E7D32),
                    child: GridView.builder(
                      physics: const AlwaysScrollableScrollPhysics(), // Pull-to-refresh için gerekli
                      padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 8),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.92,
                      ),
                      itemCount: products.length,
                      itemBuilder: (context, index) {
                        final product = products[index];
                        // Sepet miktarı (_selectedQuantities'ten alınıyor)
                        final quantity = _selectedQuantities[product.id] ?? 0;
                        
                        return _buildProductCard(product, quantity);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        );
          },
        ),
      ),
    );
  }

  Widget _buildProductCard(ListProductsModel product, int quantity) {
    final productId = product.id;
    final name = product.name;
    final stock = product.stockQuantity ?? -1;
    // Fiyat direkt TL cinsinde geliyor (int olarak)
    final price = (product.retailSellingPrice ?? 0).toDouble();
    final hasVAT = product.retailTaxRate != null && (product.retailTaxRate?.percentage ?? 0) > 0;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: Colors.grey[200]!,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Ürün adı - tek satır
          Text(
            name,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              height: 1.2,
              letterSpacing: -0.5,
              color: Colors.black87,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          // Stok bilgisi (başlık ile fiyat arasında)
          Text(
            'Stok: ${stock < 0 ? stock : '$stock adet'}',
            style: TextStyle(
              fontSize: 12,
              color: stock < 0 ? Colors.red : Colors.grey[600],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          // Fiyat
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '₺${price.toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32),
                ),
              ),
              if (hasVAT)
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: Text(
                    '(%KDV)',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          // Miktar seçici (görseldeki gibi)
          Container(
            height: 28,
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Azalt butonu
                Expanded(
                  child: GestureDetector(
                    onTap: () => _decreaseQuantity(productId),
                    child: Container(
                      height: 28,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.remove,
                          size: 16,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ),
                ),
                // Miktar
                Expanded(
                  child: Text(
                    quantity.toString(),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ),
                // Artır butonu
                Expanded(
                  child: GestureDetector(
                    onTap: () => _increaseQuantity(productId),
                    child: Container(
                      height: 28,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.add,
                          size: 16,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          // Sepete ekle / Sepetten çıkar butonu
          GestureDetector(
            onTap: () {
              if (quantity == 0) {
                _addToCart(productId);
              } else {
                _removeFromCart(productId);
              }
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: quantity == 0
                    ? const Color(0xFF2E7D32)
                    : Colors.red[600],
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    quantity == 0 ? Icons.add : Icons.remove,
                    size: 14,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    quantity == 0 ? 'Sepete Ekle' : 'Sepetten Çıkar',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showBarcodeDialog() async {
    // Kamera ile barkod okutma sayfasına git
    if (!mounted) return;
    
    final result = await context.push<String>('/barcode-scanner');
    
    if (result != null && result.isNotEmpty && mounted) {
      await _processBarcode(result);
    }
  }

  Future<void> _processBarcode(String barcode) async {
    print('[LOG] ============================================');
    print('[LOG] 📱 BARKOD İŞLEMİ BAŞLADI');
    print('[LOG] ============================================');
    print('[LOG] 📋 Okunan Barkod Değeri: "$barcode"');
    print('[LOG] 📋 Barkod Uzunluğu: ${barcode.length} karakter');
    print('[LOG] 📋 İşlem Zamanı: ${DateTime.now().toIso8601String()}');
    
    // Loading göster
    if (!mounted) {
      print('[LOG] ❌ Widget mounted değil, işlem iptal edildi');
      return;
    }
    
    // Context'i ERKEN yakala ve sakla (widget unmount olsa bile kullanılabilir)
    final scaffoldContext = context;
    BuildContext? dialogContext;
    
    showDialog(
      context: scaffoldContext,
      barrierDismissible: false,
      useRootNavigator: true, // Root navigator kullan
      builder: (dialogBuildContext) {
        dialogContext = dialogBuildContext;
        return WillPopScope(
          onWillPop: () async => false, // Geri tuşuyla kapatmayı engelle
          child: const Center(child: CircularProgressIndicator()),
        );
      },
    );

    try {
      print('[LOG] 🔄 API çağrısı başlatılıyor...');
      print('[LOG]    Mode: recognize');
      print('[LOG]    Endpoint: /utils/barcode/process');
      
      // recognize modunu kullan (sadece ürün tanıma, miktar hesaplama yok)
      final response = await _repository.processBarcode(barcode, 'recognize');

      if (!mounted) {
        print('[LOG] ❌ Widget mounted değil (API çağrısından sonra), işlem iptal edildi');
        return;
      }
      
      // Loading dialog'u kapat - context'i kontrol ederek güvenli hale getir
      if (dialogContext != null && mounted) {
        try {
          Navigator.of(dialogContext!, rootNavigator: true).pop();
          print('[LOG] ✅ Loading dialog kapatıldı');
        } catch (e) {
          print('[LOG] ⚠️ Loading dialog kapatılırken hata: $e');
        }
      }

      print('[LOG] 📥 API Response alındı');
      print('[LOG]    Response null mu? ${response == null}');
      
      if (response == null) {
        print('[LOG] ❌ API Response null - Hata oluştu');
        
        // Loading dialog'u kapat
        if (dialogContext != null && mounted) {
          try {
            final navigator = Navigator.of(dialogContext!, rootNavigator: true);
            if (navigator.canPop()) {
              navigator.pop();
            }
          } catch (e) {
            print('[LOG] ⚠️ Loading dialog kapatılamadı: $e');
          }
        }
        
        // Hata mesajı göster
        if (mounted) {
          try {
            await Future.delayed(const Duration(milliseconds: 150));
            ScaffoldMessenger.of(scaffoldContext).showSnackBar(
              const SnackBar(
                content: Text('Barkod okunurken bir hata oluştu'),
                backgroundColor: Colors.red,
                duration: Duration(seconds: 2),
              ),
            );
          } catch (e) {
            print('[LOG] ⚠️ ScaffoldMessenger hatası (response null): $e');
          }
        }
        return;
      }

      print('[LOG] 📊 API Response Detayları:');
      print('[LOG]    Success: ${response.success}');
      print('[LOG]    Message: ${response.message ?? "null"}');
      print('[LOG]    Data null mu? ${response.data == null}');

      // API'den başarısız response geldi (success: false)
      if (response.success != true) {
        print('[LOG] ❌ API başarısız response döndü');
        print('[LOG]    Success: ${response.success}');
        print('[LOG]    Message: ${response.message ?? "null"}');
        print('[LOG]    Data: ${response.data}');
        
        // BarcodeProcessModel'den mesaj al (eğer varsa)
        String errorMessage = response.message ?? 'Barkod okunurken bir hata oluştu';
        if (response.data != null && response.data!.message != null && response.data!.message!.isNotEmpty) {
          errorMessage = response.data!.message!;
        }
        
        // Loading dialog'u kapat
        if (dialogContext != null && mounted) {
          try {
            final navigator = Navigator.of(dialogContext!, rootNavigator: true);
            if (navigator.canPop()) {
              navigator.pop();
            }
          } catch (e) {
            print('[LOG] ⚠️ Loading dialog kapatılamadı: $e');
          }
        }
        
        // Hata mesajı göster
        if (mounted) {
          try {
            await Future.delayed(const Duration(milliseconds: 150));
            ScaffoldMessenger.of(scaffoldContext).showSnackBar(
              SnackBar(
                content: Text(errorMessage),
                backgroundColor: Colors.orange,
                duration: const Duration(seconds: 3),
              ),
            );
          } catch (e) {
            print('[LOG] ⚠️ ScaffoldMessenger hatası (API başarısız): $e');
          }
        }
        return;
      }

      final barcodeData = response.data;
      print('[LOG] 📦 BarcodeData detayları:');
      print('[LOG]    BarcodeData null mu? ${barcodeData == null}');
      
      if (barcodeData == null || barcodeData.product == null) {
        print('[LOG] ❌ BarcodeData veya Product null');
        print('[LOG]    BarcodeData: ${barcodeData != null ? "var" : "null"}');
        print('[LOG]    Product: ${barcodeData?.product != null ? "var" : "null"}');
        
        // Loading dialog'u kapat ve yerine hata mesajı dialog'u göster
        if (dialogContext != null && mounted) {
          try {
            // Önce loading dialog'u kapat
            if (Navigator.of(dialogContext!, rootNavigator: true).canPop()) {
              Navigator.of(dialogContext!, rootNavigator: true).pop();
              print('[LOG] ✅ Loading dialog kapatıldı (ürün bulunamadı)');
            }
            
            // Kısa bir bekleme
            await Future.delayed(const Duration(milliseconds: 100));
            
            // Hata mesajı dialog'u göster
            if (mounted) {
              showDialog(
                context: scaffoldContext,
                barrierDismissible: true,
                useRootNavigator: true,
                builder: (ctx) => AlertDialog(
                  title: const Text('Ürün Bulunamadı'),
                  content: const Text('Bu barkod için ürün bulunamadı.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx, rootNavigator: true).pop(),
                      child: const Text('Tamam'),
                    ),
                  ],
                ),
              );
              print('[LOG] ✅ Hata mesajı dialog\'u gösterildi');
            }
          } catch (e) {
            print('[LOG] ⚠️ Dialog işlemi hatası: $e');
            // Son çare: ScaffoldMessenger dene
            try {
              if (mounted) {
                ScaffoldMessenger.of(scaffoldContext).showSnackBar(
                  const SnackBar(
                    content: Text('Bu barkod için ürün bulunamadı'),
                    backgroundColor: Colors.orange,
                    duration: Duration(seconds: 2),
                  ),
                );
              }
            } catch (e2) {
              print('[LOG] ⚠️ ScaffoldMessenger de başarısız: $e2');
            }
          }
        }
        return;
      }

      final product = barcodeData.product!;
      print('[LOG] ✅ Ürün bulundu!');
      print('[LOG] 📦 Ürün Detayları:');
      print('[LOG]    ID: ${product.id}');
      print('[LOG]    Adı: ${product.name}');
      print('[LOG]    SKU: ${product.sku ?? "null"}');
      print('[LOG]    Barkod: ${product.barcode ?? "null"}');
      print('[LOG]    Tartılı mı? ${product.isWeighted}');
      print('[LOG]    Fiyat: ${product.retailSellingPrice}');
      print('[LOG]    Para Birimi: ${product.retailCurrency}');
      
      // Miktarı hesapla - recognize modunda her zaman 1 adet
      int quantity = 1;
      print('[LOG] 🔢 Miktar Hesaplama:');
      print('[LOG]    Mode: recognize (her zaman 1 adet)');
      print('[LOG]    Ürün Tartılı mı?: ${product.isWeighted}');
      print('[LOG]    Final Quantity: $quantity');

      // Sepete ekle
      final currentQuantity = _selectedQuantities[product.id] ?? 0;
      print('[LOG] 🛒 Sepet İşlemleri:');
      print('[LOG]    Mevcut Miktar: $currentQuantity');
      print('[LOG]    Eklenecek Miktar: $quantity');
      
      setState(() {
        _selectedQuantities[product.id] = currentQuantity + quantity;
      });
      
      final newQuantity = _selectedQuantities[product.id] ?? 0;
      print('[LOG]    Yeni Toplam Miktar: $newQuantity');

      // Loading dialog'u güvenli şekilde kapat
      if (dialogContext != null && mounted) {
        try {
          final navigator = Navigator.of(dialogContext!, rootNavigator: true);
          if (navigator.canPop()) {
            navigator.pop();
            print('[LOG] ✅ Loading dialog kapatıldı (başarılı)');
            
            // Kısa bir bekleme
            await Future.delayed(const Duration(milliseconds: 150));
          } else {
            print('[LOG] ⚠️ Navigator canPop() false - dialog zaten kapatılmış');
          }
        } catch (e) {
          print('[LOG] ⚠️ Loading dialog kapatılamadı: $e');
        }
      }
      
      // Başarı mesajı göster (güvenli şekilde)
      if (mounted) {
        try {
          ScaffoldMessenger.of(scaffoldContext).showSnackBar(
            SnackBar(
              content: Text(
                '${product.name} sepete eklendi (${quantity} adet)',
              ),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 2),
            ),
          );
          print('[LOG] ✅ Başarı mesajı gösterildi');
        } catch (e) {
          print('[LOG] ⚠️ ScaffoldMessenger hatası (başarı mesajı): $e');
          // ScaffoldMessenger bulunamazsa sessizce devam et (ürün zaten sepete eklendi)
        }
      }

      // Ürün listesini güncelle (yeni ürün eklenmiş olabilir)
      if (mounted) {
        print('[LOG] 🔄 Ürün listesi güncelleniyor...');
        context.read<FastsaleBloc>().add(
              const FastsaleEvent.getListProducts(
                null,
                null,
                1,
                50,
                '',
                'name',
              ),
            );
        print('[LOG] ✅ Ürün listesi güncelleme eventi gönderildi');
      }
      
      print('[LOG] ============================================');
      print('[LOG] ✅ BARKOD İŞLEMİ BAŞARIYLA TAMAMLANDI');
      print('[LOG] ============================================');
    } catch (e, stackTrace) {
      print('[LOG] ============================================');
      print('[LOG] ❌ BARKOD İŞLEMİNDE HATA OLUŞTU');
      print('[LOG] ============================================');
      print('[LOG] ❌ Hata Türü: ${e.runtimeType}');
      print('[LOG] ❌ Hata Mesajı: $e');
      print('[LOG] ❌ Stack Trace:');
      print('[LOG] $stackTrace');
      print('[LOG] ============================================');
      
      if (!mounted) {
        print('[LOG] ❌ Widget mounted değil, işlem iptal edildi');
        return;
      }
      
      // Loading dialog'u kapat - güvenli şekilde
      if (dialogContext != null && mounted) {
        try {
          final navigator = Navigator.of(dialogContext!, rootNavigator: true);
          if (navigator.canPop()) {
            navigator.pop();
            print('[LOG] ✅ Loading dialog kapatıldı (hata durumunda)');
            // Kısa bir bekleme
            await Future.delayed(const Duration(milliseconds: 150));
          } else {
            print('[LOG] ⚠️ Navigator canPop() false - dialog zaten kapatılmış');
          }
        } catch (navError) {
          print('[LOG] ⚠️ Loading dialog kapatılamadı: $navError');
        }
      }
      
      // Hata mesajı göster (güvenli şekilde)
      if (mounted) {
        final errorMessage = e.toString().length > 100 ? e.toString().substring(0, 100) + "..." : e.toString();
        print('[LOG] 📱 Kullanıcıya hata mesajı gösteriliyor: $errorMessage');
        try {
          ScaffoldMessenger.of(scaffoldContext).showSnackBar(
            SnackBar(
              content: Text('Barkod okunurken bir hata oluştu: $errorMessage'),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 3),
            ),
          );
          print('[LOG] ✅ Hata mesajı gösterildi');
        } catch (scaffoldError) {
          print('[LOG] ⚠️ ScaffoldMessenger hatası: $scaffoldError');
          // ScaffoldMessenger bulunamazsa sessizce devam et
        }
      }
    }
  }
}
