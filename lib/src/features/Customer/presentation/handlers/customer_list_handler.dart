import 'package:synclist/src/features/FastSale/data/models/list_customers_model.dart';
import 'package:synclist/src/core/network/config.dart';

// Müşteri listesi cache mekanizması (static - tüm handler instance'ları arasında paylaşılır)
class _CustomerListCache {
  static List<ListCustomersModel>? _cachedCustomers;
  static String? _cachedToken; // Cache'i hangi token ile ilişkilendirildiğini tut

  static List<ListCustomersModel>? get cachedCustomers => _cachedCustomers;
  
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
  
  static Future<void> setCache(List<ListCustomersModel> customers) async {
    final currentToken = await Config.storage.read(key: 'access_token');
    _cachedCustomers = customers;
    _cachedToken = currentToken; // Token'ı kaydet
  }
  
  static void clearCache() {
    _cachedCustomers = null;
    _cachedToken = null;
  }
}

class CustomerListHandler {
  // Cache'i temizle (sayfa yenilendiğinde çağrılabilir)
  static void clearCustomerCache() {
    _CustomerListCache.clearCache();
  }
  
  // Cache kontrolü için public metodlar
  static Future<bool> hasCache() async {
    return await _CustomerListCache.hasCache();
  }
  
  static List<ListCustomersModel>? get cachedCustomers => _CustomerListCache.cachedCustomers;
  
  static Future<void> setCache(List<ListCustomersModel> customers) async {
    await _CustomerListCache.setCache(customers);
  }
}

