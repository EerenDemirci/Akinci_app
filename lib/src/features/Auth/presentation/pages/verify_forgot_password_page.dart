import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';
import '../../../../constant/custom_toast_notification.dart';
import '../../data/service/service.dart';
import '../../data/service/cf_turnstile_service.dart';

class VerifyForgotPasswordPage extends StatefulWidget {
  final String email;

  const VerifyForgotPasswordPage({super.key, required this.email});

  @override
  State<VerifyForgotPasswordPage> createState() => _VerifyForgotPasswordPageState();
}

class _VerifyForgotPasswordPageState extends State<VerifyForgotPasswordPage> {
  final List<TextEditingController> _codeControllers = List.generate(
    6,
    (index) => TextEditingController(),
  );
  final List<FocusNode> _focusNodes = List.generate(
    6,
    (index) => FocusNode(),
  );
  bool _isLoading = false;
  bool _isResending = false;

  @override
  void initState() {
    super.initState();
    CfTurnstileService.updateToken();
  }

  @override
  void dispose() {
    for (var controller in _codeControllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  String get _otpCode => _codeControllers.map((c) => c.text).join();

  void _verifyCode() async {
    final code = _otpCode;

      if (code.length != 6) {
      customToastNotification(
        context,
        'Lütfen 6 haneli doğrulama kodunu giriniz',
        ToastificationType.error,
      );
        return;
      }

      setState(() {
        _isLoading = true;
      });

    try {
      final result = await AuthService().verifyResetPasswordOtp(widget.email, code);
      
        setState(() {
          _isLoading = false;
        });

      if (result?.exception != null) {
        customToastNotification(
          context,
          result?.exception!.graphqlErrors.first.message ?? 'Doğrulama kodu hatalı',
          ToastificationType.error,
        );
      } else if (result?.parsedData?.mobileVerifyResetPasswordOtp.success == true) {
        final resetToken = result?.parsedData?.mobileVerifyResetPasswordOtp.resetToken;
        
        customToastNotification(
          context,
          result?.parsedData?.mobileVerifyResetPasswordOtp.message ?? 'Doğrulama başarılı',
          ToastificationType.success,
        );
        
        // Yeni şifre sayfasına resetToken ile yönlendir
        if (mounted && resetToken != null) {
          context.go('/new-password', extra: resetToken);
        }
      } else {
        customToastNotification(
          context,
          'Doğrulama kodu hatalı veya süresi dolmuş',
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

  void _resendCode() async {
    setState(() {
      _isResending = true;
    });

    try {
      final result = await AuthService().sendOtpForResetPassword(widget.email);
      
      setState(() {
        _isResending = false;
      });

      if (result?.exception != null) {
        customToastNotification(
          context,
          result?.exception!.graphqlErrors.first.message ?? 'Kod gönderilemedi',
          ToastificationType.error,
        );
      } else {
        // Kod alanlarını temizle
        for (var controller in _codeControllers) {
          controller.clear();
        }
        _focusNodes[0].requestFocus();
        
        customToastNotification(
          context,
          result?.parsedData?.mobileSendOtpForResetPassword.message ?? 'Doğrulama kodu tekrar gönderildi',
          ToastificationType.success,
        );
      }
    } catch (e) {
      setState(() {
        _isResending = false;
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 40),
                      // Geri butonu ve Başlık
                      Row(
                        children: [
                GestureDetector(
                            onTap: () => context.go('/forgot-password'),
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.arrow_back_ios_new,
                                color: Colors.black,
                                size: 20,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: RichText(
                              text: const TextSpan(
                    style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 24,
                                  height: 1.25,
                                  letterSpacing: -0.5,
                                  fontWeight: FontWeight.w700,
                                ),
                                children: [
                                  TextSpan(text: 'Kodu Doğrula '),
                                  TextSpan(
                                    text: '!',
                                    style: TextStyle(color: Color(0xFF16A34A)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Açıklama
                      RichText(
                        text: TextSpan(
                          style: const TextStyle(
                            fontSize: 14,
                            fontFamily: 'Dm Sans',
                            fontWeight: FontWeight.w400,
                            color: Colors.black54,
                            height: 1.5,
                          ),
                          children: [
                            const TextSpan(text: 'Doğrulama kodu '),
                            TextSpan(
                              text: widget.email,
                              style: const TextStyle(
                                color: Color(0xFF2E7D32),
                      fontWeight: FontWeight.w600,
                              ),
                            ),
                            const TextSpan(text: ' adresine gönderildi.'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                      
                      // 6 Haneli Kod Girişi
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(6, (index) => _buildCodeBox(index)),
                      ),
                      const SizedBox(height: 40),
                      
                      // Doğrula butonu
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
                            onPressed: _isLoading ? null : _verifyCode,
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
                                    "Doğrula",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontFamily: 'Dm Sans',
                                    ),
                                  ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      
                      // Tekrar gönder
                      Center(
                        child: GestureDetector(
                          onTap: _isResending ? null : _resendCode,
                          child: _isResending
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Color(0xFF2E7D32),
                                  ),
                                )
                              : RichText(
                                  text: const TextSpan(
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: 'Dm Sans',
                                      color: Colors.black54,
                                    ),
                                    children: [
                                      TextSpan(text: 'Kod almadın mı? '),
                                      TextSpan(
                                        text: 'Tekrar Gönder',
                                        style: TextStyle(
                                          color: Color(0xFF2E7D32),
                                          fontWeight: FontWeight.w600,
                    ),
                  ),
                                    ],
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
          ],
        ),
      ),
    );
  }

  Widget _buildCodeBox(int index) {
    return SizedBox(
      width: 50,
      height: 56,
      child: TextField(
        controller: _codeControllers[index],
        focusNode: _focusNodes[index],
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        decoration: InputDecoration(
          counterText: '',
          contentPadding: const EdgeInsets.symmetric(vertical: 16),
          filled: true,
          fillColor: const Color(0xFF2E7D32),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFF16A34A), width: 2),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty && index < 5) {
            _focusNodes[index + 1].requestFocus();
          } else if (value.isEmpty && index > 0) {
            _focusNodes[index - 1].requestFocus();
          }
          
          // Otomatik doğrulama (6 hane girildiğinde)
          if (_otpCode.length == 6) {
            _verifyCode();
          }
        },
      ),
    );
  }
}
