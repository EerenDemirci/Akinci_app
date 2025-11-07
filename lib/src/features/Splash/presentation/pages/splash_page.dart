import 'package:synclist/src/core/network/config.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../widgets/slide_to_start.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  AnimationController? _fadeController;
  Animation<double>? _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimations();
  }

  void _initializeAnimations() {
    // Fade animasyon controller'ı
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(
      CurvedAnimation(
        parent: _fadeController!,
        curve: Curves.easeInOut,
      ),
    );
  }

  void _startAnimations() async {
    // Başlangıç animasyonları (görsel gösterimi)
    // Fade animasyonu slide butonuna tıklanınca tetiklenecek
  }

  Future<void> _goToLogin() async {
    if (!mounted) return;
    // İlk kurulum flag'ini set et - splash ekranı bir daha gösterilmeyecek
    await Config.storage.write(key: 'has_seen_splash', value: 'true');
    
    // Fade-out animasyonunu başlat
    await _fadeController?.forward();
    // Animasyon tamamlandıktan sonra yönlendir
    await Future.delayed(const Duration(milliseconds: 500));
    if (mounted) {
      Config.storage.read(key: 'access_token').then((value) {
        if (value != null) {
          // ignore: use_build_context_synchronously
          context.go('/');
        } else {
          // ignore: use_build_context_synchronously
          context.go('/login');
        }
      });
    }
  }

  @override
  void dispose() {
    _fadeController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: AnimatedBuilder(
        animation: _fadeAnimation ?? const AlwaysStoppedAnimation(1.0),
        builder: (context, child) {
          return Opacity(
            opacity: _fadeAnimation?.value ?? 1.0,
            child: Container(
              width: size.width,
              height: size.height,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [
                    Color(0x3380F988), // %20 opaklık yeşil
                    Color(0x33FFF41A), // %20 opaklık sarı
                  ],
                  stops: [0.0, 1.0],
                ),
              ),
              child: SafeArea(
                child: Stack(
                  children: [
                    // Üst metin
                    Positioned(
                      left: 24,
                      right: 24,
                      top: 24,
                      child: _SplashTitle(),
                    ),
                    // Orta görsel
                    Positioned.fill(
                      child: Center(
                        child: AnimatedOpacity(
                          opacity: 1,
                          duration: const Duration(milliseconds: 600),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: _SplashCenterImage(),
                          ),
                        ),
                      ),
                    ),
                    // Alt CTA (slide to start)
                    Positioned(
                      left: 16,
                      right: 16,
                      bottom: 24,
                      child: Center(
                        child: SlideToUnlock(
                          width: MediaQuery.of(context).size.width - 32,
                          height: 64,
                          onUnlock: _goToLogin,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SplashTitle extends StatelessWidget {
  const _SplashTitle();

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: const TextSpan(
        style: TextStyle(
          color: Colors.black,
          fontFamily: 'Inter',
          fontSize: 28,
          height: 1.25,
          fontWeight: FontWeight.w700,
        ),
        children: [
          const TextSpan(text: 'Easytrade\'de\n'),
          const TextSpan(text: 'işletmenizi en az sizin\n'),
          const TextSpan(text: 'kadar seviyoruz '),
          TextSpan(
            text: '!',
            style: TextStyle(color: Color(0xFF16A34A)),
          ),
        ],
      ),
    );
  }
}

class _SplashCenterImage extends StatelessWidget {
  const _SplashCenterImage();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.7,
      child: Image.asset(
        'assets/images/Splash_Picture.png',
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => const SizedBox.shrink(),
      ),
    );
  }
}
