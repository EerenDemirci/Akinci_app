import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:synclist/src/features/Auth/data/service/cf_turnstile_service.dart';
import 'package:synclist/src/features/Auth/data/service/service.dart';
import 'package:synclist/src/features/Auth/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';
import '../../../../widgets/app_button.dart';
import '../../../../constant/app_dimensions.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  @override
  void initState() {
    CfTurnstileService.updateToken();

    super.initState();
  }

  void _handleGoogleLogin() {
    // Handle Google login
    print('Google login pressed');
    AuthService().loginWithGoogle(context).then((value) {
      if (value!.hasException == false) {
        context.go('/list');
      } else {
        customToastNotification(context, value.exception!.graphqlErrors.first.message, ToastificationType.error);
      }
    });
  }

  Future<void> _handleAppleLogin() async {
    // Handle Apple login
    print('Apple login pressed');
    AuthService().loginWithApple(context).then((value) {
      if (value!.hasException == false) {
        context.go('/list');
      } else {
        customToastNotification(context, value.exception!.graphqlErrors.first.message, ToastificationType.error);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    final size = MediaQuery.of(context).size;

    // Debug tema durumu
    print('=== TEMA DEBUG ===');
    print('AdaptiveTheme mode: ${theme.mode}');
    print('System brightness: ${MediaQuery.of(context).platformBrightness}');
    print('Current theme brightness: ${theme.theme.brightness}');
    print('Scaffold background: ${theme.theme.scaffoldBackgroundColor}');
    print('==================');

    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          width: size.width,
          height: size.height,
          padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingXL),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: size.height * 0.15),

              // Header with logo and title
              const LoginHeader(),

              // Login Form
              LoginForm(
                emailController: _emailController,
                passwordController: _passwordController,
                formKey: _formKey,
              ),
              const SizedBox(height: AppDimensions.spacingL),

              // Login Button
              AppButton(
                borderRadius: BorderRadius.circular(999.r),
                text: LocaleKeys.login.tr(),
                isLoading: _isLoading,
                isFullWidth: true,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    setState(() {
                      _isLoading = true;
                    });
                    AuthService().login(_emailController.text, _passwordController.text, context).then((value) {
                      setState(() {
                        _isLoading = false;
                      });
                      if (value!.parsedData != null) {
                        // ignore: use_build_context_synchronously
                        context.go('/list');
                      } else {
                        customToastNotification(
                            // ignore: use_build_context_synchronously
                            context,
                            value.exception!.graphqlErrors.first.message,
                            ToastificationType.error);
                      }
                    });
                  }
                },
              ),
              const SizedBox(height: AppDimensions.spacingXL),

              // Social Login Buttons
              SocialLoginButtons(
                onGooglePressed: _handleGoogleLogin,
                onApplePressed: _handleAppleLogin,
              ),
              const Spacer(),

              // Footer
              const LoginFooter(),
            ],
          ),
        ),
      ),
    );
  }
}
