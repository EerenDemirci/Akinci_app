import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:synclist/src/features/Auth/data/service/service.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:synclist/src/core/services/navigaton_services.dart';

/// Token'ı periyodik olarak yenileyen manager
/// 
/// Kullanım:
/// - Login sonrası: TokenRefreshManager.instance.startPeriodicRefresh()
/// - Logout'ta: TokenRefreshManager.instance.stopRefresh()
/// - NavBar'da: WidgetsBindingObserver ile lifecycle dinleme
class TokenRefreshManager with WidgetsBindingObserver {
  static final TokenRefreshManager _instance = TokenRefreshManager._internal();
  static TokenRefreshManager get instance => _instance;
  
  TokenRefreshManager._internal();

  Timer? _refreshTimer;
  bool _isInitialized = false;
  
  /// Token yenileme aralığı (15 dakika)
  static const Duration _refreshInterval = Duration(minutes: 15);
  
  /// Manager'ı başlat ve lifecycle dinlemeye başla
  void initialize() {
    if (_isInitialized) return;
    
    WidgetsBinding.instance.addObserver(this);
    _isInitialized = true;
    
    if (kDebugMode) {
      debugPrint('🔄 TokenRefreshManager initialized');
    }
  }
  
  /// Manager'ı kapat
  void dispose() {
    stopRefresh();
    WidgetsBinding.instance.removeObserver(this);
    _isInitialized = false;
    
    if (kDebugMode) {
      debugPrint('🔄 TokenRefreshManager disposed');
    }
  }
  
  /// Periyodik token yenilemeyi başlat
  /// [skipInitialRefresh] true ise ilk refresh atlanır (login sonrası için)
  Future<void> startPeriodicRefresh({bool skipInitialRefresh = false}) async {
    // Önce mevcut timer'ı durdur
    stopRefresh();
    
    // Token var mı kontrol et
    final token = await Config.storage.read(key: 'access_token');
    if (token == null || token.isEmpty) {
      if (kDebugMode) {
        debugPrint('⚠️ TokenRefreshManager: Token yok, refresh başlatılmadı');
      }
      return;
    }
    
    // Login sonrası değilse hemen bir refresh yap (uygulama açılışında)
    if (!skipInitialRefresh) {
      await _performRefresh();
    } else {
      if (kDebugMode) {
        debugPrint('⏭️ TokenRefreshManager: İlk refresh atlandı (yeni login)');
      }
    }
    
    // Periyodik timer'ı başlat
    _refreshTimer = Timer.periodic(_refreshInterval, (_) async {
      await _performRefresh();
    });
    
    if (kDebugMode) {
      debugPrint('✅ TokenRefreshManager: Periyodik refresh başlatıldı (${_refreshInterval.inMinutes} dk aralıklarla)');
    }
  }
  
  /// Token yenilemeyi durdur
  void stopRefresh() {
    _refreshTimer?.cancel();
    _refreshTimer = null;
    
    if (kDebugMode) {
      debugPrint('🛑 TokenRefreshManager: Refresh durduruldu');
    }
  }
  
  /// Token yenileme işlemini gerçekleştir
  Future<void> _performRefresh() async {
    try {
      if (kDebugMode) {
        debugPrint('🔄 TokenRefreshManager: Token yenileniyor...');
      }
      
      final authService = AuthService();
      final success = await authService.refreshToken();
      
      if (success) {
        if (kDebugMode) {
          debugPrint('✅ TokenRefreshManager: Token başarıyla yenilendi');
        }
      } else {
        // Refresh başarısız - kullanıcıyı login'e yönlendir
        if (kDebugMode) {
          debugPrint('❌ TokenRefreshManager: Token yenilenemedi, login\'e yönlendiriliyor');
        }
        await _handleRefreshFailure();
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('❌ TokenRefreshManager: Refresh hatası: $e');
      }
      // Hata durumunda da login'e yönlendir
      await _handleRefreshFailure();
    }
  }
  
  /// Refresh başarısız olduğunda login'e yönlendir
  Future<void> _handleRefreshFailure() async {
    // Timer'ı durdur
    stopRefresh();
    
    // Token'ı sil
    await Config.storage.delete(key: 'access_token');
    
    // Login'e yönlendir
    try {
      final context = NavigationService().navigatorKey.currentContext;
      if (context != null && context.mounted) {
        GoRouter.of(context).go('/login');
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('⚠️ TokenRefreshManager: Login\'e yönlendirme hatası: $e');
      }
    }
  }
  
  /// App lifecycle değişikliklerini dinle
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        // Uygulama ön plana geldi - hemen bir refresh yap ve timer'ı yeniden başlat
        if (kDebugMode) {
          debugPrint('📱 App resumed - Token refresh tetikleniyor');
        }
        _onAppResumed();
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        // Uygulama arka plana gitti - timer'ı durdur (pil tasarrufu)
        if (kDebugMode) {
          debugPrint('📱 App paused/inactive - Timer durduruluyor');
        }
        _refreshTimer?.cancel();
        _refreshTimer = null;
        break;
    }
  }
  
  /// Uygulama ön plana geldiğinde
  Future<void> _onAppResumed() async {
    // Token var mı kontrol et
    final token = await Config.storage.read(key: 'access_token');
    if (token == null || token.isEmpty) {
      return;
    }
    
    // Hemen bir refresh yap
    await _performRefresh();
    
    // Timer tekrar başlat (eğer hala token geçerliyse)
    final currentToken = await Config.storage.read(key: 'access_token');
    if (currentToken != null && currentToken.isNotEmpty && _refreshTimer == null) {
      _refreshTimer = Timer.periodic(_refreshInterval, (_) async {
        await _performRefresh();
      });
    }
  }
}
