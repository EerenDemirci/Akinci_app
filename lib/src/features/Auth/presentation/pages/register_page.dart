import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';
import '../../../../constant/custom_toast_notification.dart';
import '../../data/service/service.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleRegister() async {
    if (_formKey.currentState?.validate() ?? false) {
      if (kDebugMode) {
        debugPrint('🔵 [Register] Form geçerli, kayıt başlıyor...');
      }
      
      setState(() {
        _isLoading = true;
      });

      try {
        // Ad ve soyadı birleştir
        final fullName = '${_nameController.text.trim()} ${_lastNameController.text.trim()}'.trim();
        
        final result = await AuthService().registerWithRestApi(
          name: fullName,
          email: _emailController.text.trim(),
                password: _passwordController.text,
          passwordConfirmation: _confirmPasswordController.text,
        );

        if (kDebugMode) {
          debugPrint('🔵 [Register] API yanıtı: $result');
        }

          setState(() {
            _isLoading = false;
          });

        if (result == null) {
          customToastNotification(
            context,
            'Bir hata oluştu. Lütfen tekrar deneyin.',
            ToastificationType.error,
          );
          return;
        }

        if (result['success'] == true) {
          customToastNotification(
              context,
            result['message'] ?? 'Kayıt başarılı!',
            ToastificationType.success,
          );
          
          // Token varsa ana sayfaya yönlendir, yoksa login'e
          if (result['data']?['token'] != null) {
            context.go('/');
          } else {
            // E-posta doğrulama gerekebilir
            _showSuccessDialog();
          }
        } else {
          customToastNotification(
              context,
            result['message'] ?? 'Bir hata oluştu.',
            ToastificationType.error,
          );
        }
      } catch (e) {
        if (kDebugMode) {
          debugPrint('🔴 [Register] Hata: $e');
        }
        setState(() {
          _isLoading = false;
        });
        customToastNotification(
          context,
          'Bir hata oluştu: ${e.toString()}',
          ToastificationType.error,
        );
      }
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
            Icon(Icons.check_circle, color: Color(0xFF2E7D32), size: 28),
            SizedBox(width: 12),
            Text('Kayıt Başarılı'),
          ],
        ),
        content: const Text(
          'Hesabınız başarıyla oluşturuldu.\n\n'
          'Şimdi giriş yapabilirsiniz.',
          style: TextStyle(height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.go('/login');
            },
            child: const Text(
              'Giriş Yap',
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
                                  TextSpan(text: 'Hesap Oluştur '),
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
                      const SizedBox(height: 8),
                      // Alt başlık
                      const Text(
                        'Hızlıca kayıt ol ve Easytrade\'in tüm özelliklerinden yararlan.',
                  style: TextStyle(
                          fontSize: 14,
                          fontFamily: 'Dm Sans',
                          fontWeight: FontWeight.w400,
                          color: Colors.black54,
                          height: 1.5,
                  ),
                ),
                      const SizedBox(height: 30),

                      // Ad alanı
                      const Text(
                        "Ad",
                  style: TextStyle(
                          fontSize: 14,
                          fontFamily: 'Dm Sans',
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                  ),
                ),
                      const SizedBox(height: 8),
                      TextFormField(
                  controller: _nameController,
                  keyboardType: TextInputType.name,
                        textCapitalization: TextCapitalization.words,
                        textAlignVertical: TextAlignVertical.center,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 18,
                            horizontal: 18,
                          ),
                          filled: true,
                          fillColor: const Color(0xFF2E7D32),
                          hintText: "Adınızı giriniz",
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
                            return 'Lütfen adınızı giriniz';
                    }
                    return null;
                  },
                ),
                      const SizedBox(height: 16),

                      // Soyad alanı
                      const Text(
                        "Soyad",
                        style: TextStyle(
                          fontSize: 14,
                          fontFamily: 'Dm Sans',
                          fontWeight: FontWeight.w400,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                  controller: _lastNameController,
                  keyboardType: TextInputType.name,
                        textCapitalization: TextCapitalization.words,
                        textAlignVertical: TextAlignVertical.center,
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 18,
                            horizontal: 18,
                          ),
                          filled: true,
                          fillColor: const Color(0xFF2E7D32),
                          hintText: "Soyadınızı giriniz",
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
                            return 'Lütfen soyadınızı giriniz';
                    }
                    return null;
                  },
                ),
                      const SizedBox(height: 16),

                      // E-posta alanı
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
                            return 'Lütfen e-posta adresinizi giriniz';
                    }
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                            return 'Lütfen geçerli bir e-posta adresi giriniz';
                    }
                    return null;
                  },
                ),
                      const SizedBox(height: 16),

                      // Şifre alanı
                      const Text(
                        "Şifre",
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
                            return 'Lütfen bir şifre giriniz';
                    }
                    if (value.length < 6) {
                            return 'Şifre en az 6 karakter olmalıdır';
                    }
                    return null;
                  },
                ),
                      const SizedBox(height: 16),

                      // Şifre tekrar alanı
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
                      const SizedBox(height: 30),

                      // Kayıt ol butonu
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
                            onPressed: _isLoading ? null : _handleRegister,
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
                                    "Kayıt Ol",
                      style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontFamily: 'Dm Sans',
                      ),
                    ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Zaten hesabın var mı butonu
                      Center(
                        child: GestureDetector(
                          onTap: () => context.go('/login'),
                          child: Container(
                            width: 256,
                            height: 64,
                            decoration: BoxDecoration(
                              color: const Color(0xFF292B2D),
                              borderRadius: BorderRadius.circular(32),
                            ),
                            child: const Center(
                      child: Text(
                                "Zaten Hesabın Var Mı?",
                                style: TextStyle(
                                  color: Color(0xFFF7F8FA),
                                  fontSize: 14,
                                  fontFamily: 'Dm Sans',
                                ),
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
