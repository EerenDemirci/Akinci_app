import 'dart:ui';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:toastification/toastification.dart';
import 'package:synclist/src/features/Auth/data/service/service.dart';
import 'package:synclist/src/features/Auth/data/models/login_response_model.dart';
import 'package:synclist/src/features/FastSale/presentation/widgets/customer_selection_sheet.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/fastSaleBloc/handler/get_list_handler.dart';
import 'package:synclist/src/features/Invoice/presentation/widgets/product_selection_sheet.dart';
import 'package:synclist/src/features/Home/presentation/bloc/home_bloc.dart';
import 'package:synclist/src/features/Accounting/presentation/bloc/accounting_bloc.dart';
import 'package:synclist/src/features/DailyReport/presentation/blocs/daily_report_bloc.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:synclist/src/core/network/config.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _rememberMe = false;
  bool _obscurePassword = true;
  bool _isLoading = false;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    final String email = _emailController.text.trim();
    final String password = _passwordController.text;
    final bool emailValid = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);

    if (email.isEmpty) {
      customToastNotification(context, 'Lütfen e-postanızı girin', ToastificationType.error);
      return;
    }
    if (!emailValid) {
      customToastNotification(context, 'Lütfen geçerli bir e-posta girin', ToastificationType.error);
      return;
    }
    if (password.isEmpty) {
      customToastNotification(context, 'Lütfen şifrenizi girin', ToastificationType.error);
      return;
    }
    if (password.length < 6) {
      customToastNotification(context, 'Şifre en az 6 karakter olmalıdır', ToastificationType.error);
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await AuthService().login(email, password);
      if (response?.success == true) {
        // TÜM cache'leri temizle (güvenlik için - önceki kullanıcı verileri görünmemeli)
        CustomerSelectionSheet.clearCustomerCache();
        GetListHandler.clearProductCache();
        ProductSelectionSheet.clearProductCache();
        HomeBloc.clearCache();
        AccountingBloc.clearCache();
        DailyReportBloc.clearCache();
        
        await _saveUserInfo(response!);
        customToastNotification(context, 'Giriş başarılı!', ToastificationType.success);
        await Future.delayed(const Duration(milliseconds: 100));
        if (mounted) {
          // ignore: use_build_context_synchronously
          context.go('/');
        }
      } else {
        String errorMessage = response?.message ?? 'Giriş başarısız';
        if (!emailValid) {
          errorMessage = 'Böyle bir kullanıcı bulunmamaktadır';
        } else if (errorMessage.contains('Unauthorized') || errorMessage.contains('Invalid credentials')) {
          errorMessage = 'E-posta veya şifre hatalı';
        }
        customToastNotification(context, errorMessage, ToastificationType.error);
      }
    } on Exception catch (e) {
      String errorMessage = e.toString().replaceAll('Exception: ', '');
      customToastNotification(context, errorMessage, ToastificationType.error);
    } catch (error) {
      customToastNotification(context, 'Bir hata oluştu. Lütfen tekrar deneyin.', ToastificationType.error);
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _saveUserInfo(LoginResponseModel response) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final user = response.user ?? response.data.user;
      if (user != null) {
        await prefs.setString('user_name', user.name ?? 'Kullanıcı');
        await prefs.setString('user_email', user.email ?? '');
        await prefs.setString('user_phone', user.phoneNumber?.toString() ?? '');
        await prefs.setString('user_avatar', user.avatarUrl ?? '');
      }
      await prefs.setString('user_token', response.data.token);
      await prefs.setBool('is_logged_in', true);
      
      // "Beni Hatırla" durumunu kaydet
      await Config.storage.write(key: 'remember_me', value: _rememberMe ? 'true' : 'false');
      
      // Eğer "Beni Hatırla" aktif değilse, token'ı sadece session için tut (uygulama kapanınca silinmez ama kontrol edilir)
      if (!_rememberMe) {
        // "Beni Hatırla" aktif değilse, token'ı işaretle
        await Config.storage.write(key: 'session_only', value: 'true');
      } else {
        // "Beni Hatırla" aktifse, session_only flag'ini kaldır
        await Config.storage.delete(key: 'session_only');
      }
    } catch (e) {
      debugPrint('Error saving user info: $e');
    }
  }

  void _handleRegister() {
    context.go('/register');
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
              const Color.fromRGBO(215, 39, 27, 0.12),
              const Color.fromRGBO(215, 39, 27, 0.08),
              const Color.fromRGBO(215, 39, 27, 0.10),
              Colors.white,
            ],
            stops: const [0.0, 0.25, 0.5, 0.75, 1.0],
          ),
        ),
        child: Stack(
        children: [
            /// Arka plan blur kırmızı daire
          Positioned(
              left: -size.width * 0.3,
              top: size.height * 0.3,
            child: Container(
                width: size.width * 1.3,
                height: size.height * 0.6,
              decoration: BoxDecoration(
                  color: const Color.fromRGBO(215, 39, 27, 0.12),
                  borderRadius: BorderRadius.circular(size.width),
              ),
              child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                child: Container(color: Colors.transparent),
              ),
            ),
          ),
            /// Arka plan blur açık kırmızı daire
          Positioned(
              right: -size.width * 0.4,
              top: size.height * 0.15,
            child: Container(
                width: size.width * 1.2,
                height: size.height * 0.6,
              decoration: BoxDecoration(
                  color: const Color.fromRGBO(215, 39, 27, 0.10),
                  borderRadius: BorderRadius.circular(size.width),
              ),
              child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 100, sigmaY: 100),
                child: Container(color: Colors.transparent),
              ),
            ),
          ),
          /// Sayfa içeriği
            SafeArea(
              child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 80),
                  // Başlık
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
                        TextSpan(text: 'Akıncı Mobil hesabın ile giriş yap hemen başla '),
                        TextSpan(text: '!', style: TextStyle(color: Color.fromRGBO(215, 39, 27, 1.0))),
                      ],
                    ),
                  ),
                  const SizedBox(height: 50),
                  /// Email input
                  const Text(
                    "E-Posta Adresi",
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: 'Dm Sans',
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _emailController,
                    textAlignVertical: TextAlignVertical.center,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 18),
                      filled: true,
                      fillColor: const Color.fromRGBO(215, 39, 27, 1.0),
                      hintText: "example@mail.com",
                      hintStyle: const TextStyle(color: Color.fromARGB(179, 255, 255, 255)),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.5),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.5),
                        borderSide: BorderSide.none,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.5),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 20),
                  /// Password input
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
                  TextField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    textAlignVertical: TextAlignVertical.center,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 18),
                      filled: true,
                      fillColor: const Color.fromRGBO(215, 39, 27, 1.0),
                      hintText: "********",
                      hintStyle: const TextStyle(color: Colors.white70),
                      suffixIcon: IconButton(
                        icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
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
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.5),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 15),
                  /// Remember me + Forgot password
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          _AnimatedRoundCheckbox(
                            value: _rememberMe,
                            onChanged: (value) {
                              setState(() {
                                _rememberMe = value;
                              });
                            },
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            "Beni Hatırla",
                            style: TextStyle(fontFamily: 'Dm Sans', color: Colors.black),
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: () {
                          context.go('/forgot-password');
                        },
                        child: const Text(
                          "Parolamı Unuttum",
                          style: TextStyle(color: Color.fromRGBO(215, 39, 27, 1.0), fontFamily: 'Dm Sans'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  /// Login button
                  Center(
                    child: SizedBox(
                      width: 255,
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromRGBO(215, 39, 27, 1.0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(46),
                          ),
                        ),
                        onPressed: _isLoading ? null : _handleLogin,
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
                                "Giriş Yap",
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
                  /// Hesabın yok mu
                  Center(
                    child: GestureDetector(
                      onTap: _handleRegister,
                      child: Container(
                        width: 256,
                        height: 64,
                        decoration: BoxDecoration(
                          color: const Color(0xFF292B2D),
                          borderRadius: BorderRadius.circular(32),
                        ),
                        child: const Center(
                          child: Text(
                            "Hesabın Yok Mu?",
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
        ],
        ),
      ),
    );
  }
}

class _AnimatedRoundCheckbox extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const _AnimatedRoundCheckbox({
    required this.value,
    required this.onChanged,
  });

  @override
  State<_AnimatedRoundCheckbox> createState() => _AnimatedRoundCheckboxState();
}

class _AnimatedRoundCheckboxState extends State<_AnimatedRoundCheckbox>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    const double size = 24;
    const Color activeColor = Color.fromRGBO(215, 39, 27, 1.0);
    final Color effectiveBorderColor = widget.value ? activeColor : Colors.black;
    return GestureDetector(
      onTap: () => widget.onChanged(!widget.value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: effectiveBorderColor,
            width: 1.5,
          ),
          color: widget.value ? activeColor : Colors.transparent,
        ),
        child: widget.value
            ? Icon(
                Icons.check,
                size: size * 0.6,
                color: Colors.white,
              )
            : null,
      ),
    );
  }
}
