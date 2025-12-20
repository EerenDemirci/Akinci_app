import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';
import '../../../../constant/custom_toast_notification.dart';
import '../../data/service/service.dart';
import '../../data/service/cf_turnstile_service.dart';

class NewPasswordPage extends StatefulWidget {
  final String? resetToken;
  
  const NewPasswordPage({super.key, this.resetToken});

  @override
  State<NewPasswordPage> createState() => _NewPasswordPageState();
}

class _NewPasswordPageState extends State<NewPasswordPage> {
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void initState() {
    super.initState();
    CfTurnstileService.updateToken();
    
    // Reset token yoksa geri gönder
    if (widget.resetToken == null || widget.resetToken!.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        customToastNotification(
          context,
          'Geçersiz oturum. Lütfen tekrar deneyin.',
          ToastificationType.error,
        );
        context.go('/forgot-password');
      });
    }
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _resetPassword() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    
    if (widget.resetToken == null || widget.resetToken!.isEmpty) {
      customToastNotification(
        context,
        'Geçersiz oturum. Lütfen tekrar deneyin.',
        ToastificationType.error,
      );
      context.go('/forgot-password');
      return;
    }

      setState(() {
        _isLoading = true;
      });

    try {
      final result = await AuthService().resetPassword(
        widget.resetToken!,
        _passwordController.text,
      );
      
        setState(() {
          _isLoading = false;
        });

      if (result?.exception != null) {
        customToastNotification(
          context,
          result?.exception!.graphqlErrors.first.message ?? 'Şifre sıfırlanamadı',
          ToastificationType.error,
        );
      } else if (result?.parsedData?.mobileResetPassword.success == true) {
        customToastNotification(
          context,
          result?.parsedData?.mobileResetPassword.message ?? 'Şifreniz başarıyla değiştirildi',
          ToastificationType.success,
        );
        
        // Giriş sayfasına yönlendir
        if (mounted) {
          await Future.delayed(const Duration(milliseconds: 500));
        context.go('/login');
        }
      } else {
        customToastNotification(
          context,
          'Şifre sıfırlanamadı. Lütfen tekrar deneyin.',
          ToastificationType.error,
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      customToastNotification(
        context,
        'Bir hata oluştu. Lütfen tekrar deneyin.',
        ToastificationType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white,
              const Color.fromRGBO(128, 249, 136, 0.12),
              const Color.fromRGBO(255, 244, 26, 0.10),
              const Color.fromRGBO(128, 249, 136, 0.08),
              Colors.white,
            ],
            stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Arka plan blur yeşil daire
            Positioned(
              left: -size.width * 0.3,
              top: size.height * 0.3,
              child: Container(
                width: size.width * 1.3,
                height: size.height * 0.6,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(128, 249, 136, 0.12),
                  borderRadius: BorderRadius.circular(size.width),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                  child: Container(color: Colors.transparent),
        ),
      ),
            ),
            // Arka plan blur sarı daire
            Positioned(
              right: -size.width * 0.4,
              top: size.height * 0.15,
        child: Container(
                width: size.width * 1.2,
                height: size.height * 0.6,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(255, 244, 26, 0.10),
                  borderRadius: BorderRadius.circular(size.width),
                ),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                  child: Container(color: Colors.transparent),
                ),
              ),
            ),
            // Sayfa içeriği
            SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Form(
            key: _formKey,
            child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 40),
                        // Başlık (geri butonu yok - bu akışta geri gidemezler)
                        RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 28,
                              height: 1.25,
                              letterSpacing: -0.5,
                              fontWeight: FontWeight.w700,
                            ),
              children: [
                              TextSpan(text: 'Yeni Şifre Oluştur '),
                              TextSpan(
                                text: '!',
                                style: TextStyle(color: Color(0xFF16A34A)),
                              ),
                            ],
                          ),
                ),
                        const SizedBox(height: 12),
                        // Açıklama
                        const Text(
                          'Güvenliğiniz için güçlü bir şifre oluşturun. Şifreniz en az 6 karakter olmalıdır.',
                  style: TextStyle(
                            fontSize: 14,
                            fontFamily: 'Dm Sans',
                            fontWeight: FontWeight.w400,
                            color: Colors.black54,
                            height: 1.5,
                  ),
                ),
                        const SizedBox(height: 40),

                        // Yeni Şifre
                        const Text(
                          "Yeni Şifre",
                  style: TextStyle(
                            fontSize: 14,
                            fontFamily: 'Dm Sans',
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                  ),
                ),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _passwordController,
                          obscureText: _obscurePassword,
                          textAlignVertical: TextAlignVertical.center,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 18,
                              horizontal: 18,
                            ),
                            filled: true,
                            fillColor: const Color(0xFF2E7D32),
                            hintText: "********",
                            hintStyle: const TextStyle(color: Colors.white70),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword ? Icons.visibility_off : Icons.visibility,
                              ),
                              color: Colors.white,
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.5),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.5),
                              borderSide: BorderSide.none,
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.5),
                              borderSide: const BorderSide(color: Colors.red),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.5),
                              borderSide: const BorderSide(color: Colors.red),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.5),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          style: const TextStyle(color: Colors.white),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                              return 'Lütfen yeni şifrenizi giriniz';
                    }
                    if (value.length < 6) {
                              return 'Şifre en az 6 karakter olmalıdır';
                    }
                    return null;
                  },
                ),
                        const SizedBox(height: 20),

                        // Şifre Tekrar
                        const Text(
                          "Şifre Tekrar",
                          style: TextStyle(
                            fontSize: 14,
                            fontFamily: 'Dm Sans',
                            fontWeight: FontWeight.w400,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextFormField(
                  controller: _confirmPasswordController,
                          obscureText: _obscureConfirmPassword,
                          textAlignVertical: TextAlignVertical.center,
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 18,
                              horizontal: 18,
                            ),
                            filled: true,
                            fillColor: const Color(0xFF2E7D32),
                            hintText: "********",
                            hintStyle: const TextStyle(color: Colors.white70),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscureConfirmPassword ? Icons.visibility_off : Icons.visibility,
                              ),
                              color: Colors.white,
                              onPressed: () {
                                setState(() {
                                  _obscureConfirmPassword = !_obscureConfirmPassword;
                                });
                              },
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.5),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.5),
                              borderSide: BorderSide.none,
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.5),
                              borderSide: const BorderSide(color: Colors.red),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.5),
                              borderSide: const BorderSide(color: Colors.red),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.5),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          style: const TextStyle(color: Colors.white),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                              return 'Lütfen şifrenizi tekrar giriniz';
                    }
                            if (value != _passwordController.text) {
                              return 'Şifreler eşleşmiyor';
                    }
                    return null;
                  },
                ),
                        const SizedBox(height: 40),
                        
                        // Şifreyi Değiştir butonu
                        Center(
                          child: SizedBox(
                            width: 255,
                            height: 54,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2E7D32),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(46),
                                ),
                              ),
                              onPressed: _isLoading ? null : _resetPassword,
                              child: _isLoading
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Text(
                                      "Şifreyi Değiştir",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.white,
                                        fontFamily: 'Dm Sans',
                ),
                                    ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
              ],
            ),
          ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
