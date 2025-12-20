import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';
import '../../../../constant/custom_toast_notification.dart';
import '../../data/service/service.dart';
import '../../data/service/cf_turnstile_service.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    CfTurnstileService.updateToken();
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _sendVerificationCode() async {
    debugPrint('🔵 [ForgotPassword] Butona basıldı');
    debugPrint('🔵 [ForgotPassword] Form valid mi: ${_formKey.currentState?.validate()}');
    
    if (_formKey.currentState?.validate() ?? false) {
      debugPrint('🔵 [ForgotPassword] Form geçerli, email: ${_emailController.text}');
      
      setState(() {
        _isLoading = true;
      });

      debugPrint('🔵 [ForgotPassword] REST API çağrısı başlıyor...');
      
      try {
        final result = await AuthService().sendForgotPasswordEmail(_emailController.text);
        
        debugPrint('🔵 [ForgotPassword] API yanıtı geldi');
        debugPrint('🔵 [ForgotPassword] result: $result');
        
          setState(() {
            _isLoading = false;
          });
        
        if (result == null) {
          debugPrint('🔴 [ForgotPassword] API null döndü!');
          customToastNotification(
            context,
            'Bir hata oluştu. Lütfen tekrar deneyin.',
            ToastificationType.error,
          );
          return;
        }
        
        if (result['success'] == true) {
          debugPrint('🟢 [ForgotPassword] Başarılı!');
          customToastNotification(
            context,
            result['message'] ?? 'Şifre sıfırlama bağlantısı e-posta adresinize gönderildi.',
            ToastificationType.success,
          );
          
          // Kullanıcıya bilgi ver ve login'e yönlendir
          if (mounted) {
            _showSuccessDialog();
          }
        } else {
          debugPrint('🔴 [ForgotPassword] Başarısız: ${result['message']}');
          customToastNotification(
            context,
            result['message'] ?? 'Bir hata oluştu.',
            ToastificationType.error,
          );
        }
      } catch (e, stackTrace) {
        debugPrint('🔴 [ForgotPassword] CATCH HATASI: $e');
        debugPrint('🔴 [ForgotPassword] StackTrace: $stackTrace');
        setState(() {
          _isLoading = false;
        });
        customToastNotification(
          context,
          'Bir hata oluştu: ${e.toString()}',
          ToastificationType.error,
        );
      }
    } else {
      debugPrint('🔴 [ForgotPassword] Form geçersiz!');
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Row(
          children: [
            Icon(Icons.mark_email_read, color: Color(0xFF2E7D32), size: 28),
            SizedBox(width: 12),
            Text('E-posta Gönderildi'),
          ],
        ),
        content: const Text(
          'Şifre sıfırlama bağlantısı e-posta adresinize gönderildi.\n\n'
          'Lütfen e-postanızı kontrol edin ve gelen bağlantıya tıklayarak şifrenizi sıfırlayın.',
          style: TextStyle(height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.go('/login');
            },
            child: const Text(
              'Tamam',
              style: TextStyle(
                color: Color(0xFF2E7D32),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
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
                        // Geri butonu ve Başlık
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => context.go('/login'),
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
                            TextSpan(text: 'Şifremi Unuttum '),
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
                      const Text(
                        'E-posta adresinizi girin ve şifrenizi sıfırlamak için size bir doğrulama kodu gönderelim.',
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: 'Dm Sans',
                          fontWeight: FontWeight.w400,
                          color: Colors.black54,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 40),
                      // Email label
                      const Text(
                        "E-posta Adresi",
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: 'Dm Sans',
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Email input
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        textAlignVertical: TextAlignVertical.center,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 18,
                            horizontal: 18,
                          ),
                          filled: true,
                          fillColor: const Color(0xFF2E7D32),
                          hintText: "example@mail.com",
                          hintStyle: const TextStyle(
                            color: Color.fromARGB(179, 255, 255, 255),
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
                            return 'Lütfen e-posta adresinizi girin';
                          }
                          if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                            return 'Lütfen geçerli bir e-posta adresi girin';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 40),
                      // Doğrulama Kodu Gönder butonu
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
                            onPressed: _isLoading ? null : _sendVerificationCode,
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
                                    "Doğrulama Kodu Gönder",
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
                      // Giriş yap linki
                      Center(
                        child: GestureDetector(
                          onTap: () => context.go('/login'),
                          child: RichText(
                            text: const TextSpan(
                              style: TextStyle(
                                fontSize: 14,
                                fontFamily: 'Dm Sans',
                                color: Colors.black54,
                              ),
                              children: [
                                TextSpan(text: 'Şifreni hatırladın mı? '),
                                TextSpan(
                                  text: 'Giriş Yap',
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
          ),
        ],
        ),
      ),
    );
  }
}
