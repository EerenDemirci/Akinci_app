import 'package:flutter/material.dart';

/// QR Login başarı sayfası - Animasyonlu başarı mesajı gösterir
/// 
/// Kullanım:
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(
///     builder: (context) => QrLoginSuccessPage(
///       onComplete: () => context.pop(),
///     ),
///   ),
/// );
/// ```
class QrLoginSuccessPage extends StatefulWidget {
  /// Başarı animasyonu tamamlandıktan sonra çağrılacak callback
  final VoidCallback? onComplete;
  
  /// Otomatik kapanma süresi (milisaniye). null ise otomatik kapanmaz.
  final int? autoCloseDuration;
  
  /// Başarı mesajı
  final String message;

  const QrLoginSuccessPage({
    super.key,
    this.onComplete,
    this.autoCloseDuration = 3000, // Animasyonlar ~2.5 saniye sürüyor, 3 saniye yeterli
    this.message = 'Giriş Onaylandı',
  });

  @override
  State<QrLoginSuccessPage> createState() => _QrLoginSuccessPageState();
}

class _QrLoginSuccessPageState extends State<QrLoginSuccessPage>
    with TickerProviderStateMixin {
  late AnimationController _scaleController;
  late AnimationController _fadeController;
  late AnimationController _checkController;
  
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _checkAnimation;

  @override
  void initState() {
    super.initState();

    // Scale animasyonu - İkonun büyüyerek gelmesi
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _scaleController,
        curve: Curves.elasticOut,
      ),
    );

    // Fade animasyonu - Metnin yavaşça belirmesi
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _fadeController,
        curve: Curves.easeInOut,
      ),
    );

    // Check animasyonu - Check işaretinin belirmesi
    _checkController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _checkAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _checkController,
        curve: Curves.easeOut, // ElasticOut yerine easeOut kullan - opacity için daha güvenli
      ),
    );

    // Animasyonları başlat
    _startAnimations();
  }

  void _startAnimations() {
    // Widget'ın tamamen yüklenmesini bekle
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      
      // Önce scale animasyonu (ikon büyüyerek gelir)
      _scaleController.forward();
      
      // Sonra check animasyonu (check işareti belirir)
      Future.delayed(const Duration(milliseconds: 400), () {
        if (mounted) {
          _checkController.forward();
        }
      });
      
      // En son fade animasyonu (metin belirir)
      Future.delayed(const Duration(milliseconds: 600), () {
        if (mounted) {
          _fadeController.forward();
        }
      });

      // Otomatik kapanma - animasyonlar tamamlandıktan sonra
      if (widget.autoCloseDuration != null) {
        // Animasyonların tamamlanmasını bekle (600ms scale + 400ms delay + 500ms check + 600ms delay + 800ms fade)
        // Toplam yaklaşık 1900ms, ekstra 500ms ekleyerek 2.5 saniye yapıyoruz
        final totalAnimationDuration = 2500;
        final delay = widget.autoCloseDuration! > totalAnimationDuration 
            ? widget.autoCloseDuration! 
            : totalAnimationDuration;
        
        Future.delayed(Duration(milliseconds: delay), () {
          if (mounted) {
            widget.onComplete?.call();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _scaleController.dispose();
    _fadeController.dispose();
    _checkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height - 
                         MediaQuery.of(context).padding.top - 
                         MediaQuery.of(context).padding.bottom,
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Animasyonlu başarı ikonu
                    AnimatedBuilder(
                      animation: _scaleAnimation,
                      builder: (context, child) {
                        // Scale değerini clamp et - elasticOut bazen 1'den büyük değer verebilir ama bu normal
                        // Sadece negatif değerleri önle
                        final scale = _scaleAnimation.value.clamp(0.0, double.infinity);
                        return Transform.scale(
                          scale: scale,
                          child: Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              color: const Color(0xFF2E7D32).withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              clipBehavior: Clip.hardEdge, // Overflow'u önlemek için
                              children: [
                                // Dış daire
                                Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF2E7D32).withOpacity(0.2),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                // Check işareti
                                AnimatedBuilder(
                                  animation: _checkAnimation,
                                  builder: (context, child) {
                                    // Opacity değerini 0-1 aralığında clamp et
                                    final opacity = _checkAnimation.value.clamp(0.0, 1.0);
                                    // Scale değeri 0.5 ile 1.0 arasında olmalı
                                    final scale = (0.5 + (_checkAnimation.value * 0.5)).clamp(0.5, 1.0);
                                    return Transform.scale(
                                      scale: scale,
                                      child: Opacity(
                                        opacity: opacity,
                                        child: const Icon(
                                          Icons.check,
                                          size: 60,
                                          color: Color(0xFF2E7D32),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 40),
                    // Animasyonlu başarı mesajı
                    AnimatedBuilder(
                      animation: _fadeAnimation,
                      builder: (context, child) {
                        // Opacity değerini 0-1 aralığında clamp et
                        final opacity = _fadeAnimation.value.clamp(0.0, 1.0);
                        return Opacity(
                          opacity: opacity,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.3),
                              end: Offset.zero,
                            ).animate(
                              CurvedAnimation(
                                parent: _fadeController,
                                curve: Curves.easeOut,
                              ),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                  child: Text(
                                    widget.message,
                                    style: const TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF2E7D32),
                                    ),
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                  child: Text(
                                    'İşlem başarıyla tamamlandı',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.grey[600],
                                    ),
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


