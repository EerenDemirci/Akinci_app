import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/fastSaleBloc/fastsale_bloc.dart';
import 'package:synclist/src/features/FastSale/data/models/list_products_model.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Ürün listesi cache mekanizması (static - tüm handler instance'ları arasında paylaşılır)
class _ProductCache {
  static List<ListProductsModel>? _cachedProducts;
  static bool _isLoading = false;
  static String? _cachedToken; // Cache'i hangi token ile ilişkilendirildiğini tut

  static List<ListProductsModel>? get cachedProducts => _cachedProducts;
  
  static Future<bool> hasCache() async {
    // Token kontrolü yap - token değiştiyse cache geçersiz
    final currentToken = await Config.storage.read(key: 'access_token');
    // Token değiştiyse veya token yoksa cache'i temizle
    if (currentToken != _cachedToken || currentToken == null) {
      _cachedProducts = null;
      _cachedToken = null;
      return false;
    }
    return _cachedProducts != null && _cachedProducts!.isNotEmpty;
  }
  
  static Future<void> setCache(List<ListProductsModel> products) async {
    final currentToken = await Config.storage.read(key: 'access_token');
    _cachedProducts = products;
    _cachedToken = currentToken; // Token'ı kaydet
  }
  
  static void clearCache() {
    _cachedProducts = null;
    _cachedToken = null;
  }
  
  static bool get isLoading => _isLoading;
  
  static void setLoading(bool loading) {
    _isLoading = loading;
  }
}

class GetListHandler {
  final FastSaleRepository fastSaleRepository;

  GetListHandler({required this.fastSaleRepository});
  
  // Cache'i temizle (sayfa yenilendiğinde çağrılabilir)
  static void clearProductCache() {
    _ProductCache.clearCache();
  }
  
  // Cache kontrolü için public metodlar
  static Future<bool> hasCache() async {
    return await _ProductCache.hasCache();
  }
  
  static List<ListProductsModel>? get cachedProducts => _ProductCache.cachedProducts;
  
  Future<void> call(FastsaleEvent event, Emitter<FastsaleState> emit) async {
    // Token kontrolü yap ve cache'i kontrol et
    final cacheExists = await _ProductCache.hasCache();
    
    // Eğer arama yapılıyorsa (search boş değilse), yerel filtreleme yap
    if (event.search.isNotEmpty && cacheExists && _ProductCache.cachedProducts != null) {
      // Yerel filtreleme yap
      final searchLower = event.search.toLowerCase();
      final filteredProducts = _ProductCache.cachedProducts!.where((product) {
        final name = product.name.toLowerCase();
        return name.contains(searchLower);
      }).toList();
      
      emit(FastsaleState.loaded(
        listProducts: filteredProducts,
        allProducts: _ProductCache.cachedProducts!,
      ));
      return;
    }

    // Cache varsa ve search boşsa, cache'den yükle
    if (event.search.isEmpty && cacheExists && _ProductCache.cachedProducts != null) {
      emit(FastsaleState.loaded(
        listProducts: _ProductCache.cachedProducts!,
        allProducts: _ProductCache.cachedProducts!,
      ));
      return;
    }

    // Eğer başka bir handler yükleme yapıyorsa bekle
    if (_ProductCache.isLoading) {
      // Cache'den yükle veya yükleme bitene kadar bekle
      await Future.delayed(const Duration(milliseconds: 100));
      final cacheExistsAfterWait = await _ProductCache.hasCache();
      if (cacheExistsAfterWait && _ProductCache.cachedProducts != null) {
        emit(FastsaleState.loaded(
          listProducts: _ProductCache.cachedProducts!,
          allProducts: _ProductCache.cachedProducts!,
        ));
        return;
      }
    }

    // Cache boşsa veya force refresh ise API'den çek
    _ProductCache.setLoading(true);
    emit(const FastsaleState.loading());
    try {
      // İlk yüklemede tüm ürünleri çekmek için büyük perPage kullan
      final perPage = event.search.isEmpty ? 1000 : event.perPage;
      
      final result = await fastSaleRepository.getListProducts(
        event.direction, 
        event.filters, 
        event.page, 
        perPage, 
        '', // İlk yüklemede search boş - tüm ürünleri çek
        event.sort,
      );
      
      if (result?.success ?? false) {
        final products = result?.data ?? [];
        // İlk yüklemede cache'i güncelle
        if (event.search.isEmpty) {
          await _ProductCache.setCache(products);
        }
        
        emit(FastsaleState.loaded(
          listProducts: products,
          allProducts: _ProductCache.cachedProducts ?? [],
        ));
      } else {
        // Hata durumunda cache varsa onu kullan
        final cacheExists = await _ProductCache.hasCache();
        if (cacheExists && _ProductCache.cachedProducts != null) {
          emit(FastsaleState.loaded(
            listProducts: _ProductCache.cachedProducts!,
            allProducts: _ProductCache.cachedProducts!,
          ));
        } else {
          // Cache yoksa boş liste göster
          emit(FastsaleState.loaded(
            listProducts: [],
            allProducts: [],
          ));
        }
      }
     
    } catch (e) {
      // Hata durumunda cache varsa onu kullan
      final cacheExists = await _ProductCache.hasCache();
      if (cacheExists && _ProductCache.cachedProducts != null) {
        emit(FastsaleState.loaded(
          listProducts: _ProductCache.cachedProducts!,
          allProducts: _ProductCache.cachedProducts!,
        ));
      } else {
        // Cache yoksa boş liste göster
        emit(FastsaleState.loaded(
          listProducts: [],
          allProducts: [],
        ));
      }
    } finally {
      _ProductCache.setLoading(false);
    }
  }
}
