import 'package:synclist/src/config/svg/svgs.dart';
import 'package:flutter/material.dart';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:toastification/toastification.dart';
import '../../../../widgets/app_button.dart';
import '../../../../widgets/app_card.dart';
import '../../../../constant/app_dimensions.dart';
import '../../../../config/theme/colors.dart';

class ChangePasswordPage extends StatefulWidget {
  const ChangePasswordPage({super.key});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isCurrentPasswordVisible = false;
  bool _isNewPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isLoading = false;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // Şifre değiştirme işlemi
  Future<void> _changePassword() async {
    if (_formKey.currentState?.validate() ?? false) {
      // Form doğrulaması başarılı
      setState(() {
        _isLoading = true;
      });

      try {
        // TODO: Şifre değiştirme API çağrısı burada yapılacak
        await Future.delayed(const Duration(seconds: 2)); // Simüle edilmiş bekleme

        // İşlem başarılı - kullanıcıya bildir ve geri dön
        if (mounted) {
          customToastNotification(context, 'Şifreniz başarıyla değiştirildi', ToastificationType.success);
          Navigator.pop(context);
        }
      } catch (e) {
        // Hata durumunda kullanıcıya bildir
        if (mounted) {
          customToastNotification(context, 'Hata oluştu: ${e.toString()}', ToastificationType.error);
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Şifre Değiştir'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.paddingL),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              AppCard(
                padding: EdgeInsets.all(AppDimensions.paddingL),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Şifre Değiştirme',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    SizedBox(height: AppDimensions.spacingM),
                    Text(
                      'Güvenliğiniz için güçlü bir şifre oluşturunuz. Şifreniz en az 8 karakter uzunluğunda olmalı ve büyük-küçük harf, rakam ve özel karakter içermelidir.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    SizedBox(height: AppDimensions.spacingXL),
                    _buildCurrentPasswordField(),
                    SizedBox(height: AppDimensions.spacingL),
                    _buildNewPasswordField(),
                    SizedBox(height: AppDimensions.spacingL),
                    _buildConfirmPasswordField(),
                    SizedBox(height: AppDimensions.spacingXL),
                    _buildPasswordStrengthIndicator(),
                    SizedBox(height: AppDimensions.spacingXL),
                    _buildSubmitButton(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentPasswordField() {
    return TextFormField(
      controller: _currentPasswordController,
      obscureText: !_isCurrentPasswordVisible,
      decoration: InputDecoration(
        labelText: 'Mevcut Şifre',
        hintText: 'Mevcut şifrenizi giriniz',
        prefixIcon: const Icon(Icons.lock_outline),
        suffixIcon: IconButton(
          icon: Icon(
            _isCurrentPasswordVisible ? Icons.visibility_off : Icons.visibility,
          ),
          onPressed: () {
            setState(() {
              _isCurrentPasswordVisible = !_isCurrentPasswordVisible;
            });
          },
        ),
        border: const OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Mevcut şifrenizi girin';
        }
        return null;
      },
    );
  }

  Widget _buildNewPasswordField() {
    return TextFormField(
      controller: _newPasswordController,
      obscureText: !_isNewPasswordVisible,
      decoration: InputDecoration(
        labelText: 'Yeni Şifre',
        hintText: 'Yeni şifrenizi giriniz',
        prefixIcon: const Icon(Icons.lock_outline),
        suffixIcon: IconButton(
          icon: Icon(
            _isNewPasswordVisible ? Icons.visibility_off : Icons.visibility,
          ),
          onPressed: () {
            setState(() {
              _isNewPasswordVisible = !_isNewPasswordVisible;
            });
          },
        ),
        border: const OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Yeni şifrenizi girin';
        }
        if (value.length < 8) {
          return 'Şifre en az 8 karakter olmalıdır';
        }
        if (!value.contains(RegExp(r'[A-Z]'))) {
          return 'Şifre en az bir büyük harf içermelidir';
        }
        if (!value.contains(RegExp(r'[a-z]'))) {
          return 'Şifre en az bir küçük harf içermelidir';
        }
        if (!value.contains(RegExp(r'[0-9]'))) {
          return 'Şifre en az bir rakam içermelidir';
        }
        if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
          return 'Şifre en az bir özel karakter içermelidir';
        }
        return null;
      },
      onChanged: (value) {
        // Şifre değiştiğinde yeniden çizim için setState
        setState(() {});
      },
    );
  }

  Widget _buildConfirmPasswordField() {
    return TextFormField(
      controller: _confirmPasswordController,
      obscureText: !_isConfirmPasswordVisible,
      decoration: InputDecoration(
        labelText: 'Yeni Şifre (Tekrar)',
        hintText: 'Yeni şifrenizi tekrar giriniz',
        prefixIcon: const Icon(Icons.lock_outline),
        suffixIcon: IconButton(
          icon: Icon(
            _isConfirmPasswordVisible ? Icons.visibility_off : Icons.visibility,
          ),
          onPressed: () {
            setState(() {
              _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
            });
          },
        ),
        border: const OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Şifrenizi tekrar girin';
        }
        if (value != _newPasswordController.text) {
          return 'Şifreler eşleşmiyor';
        }
        return null;
      },
    );
  }

  Widget _buildPasswordStrengthIndicator() {
    // Basit bir şifre gücü hesaplayıcı
    String password = _newPasswordController.text;
    double strength = 0.0;

    if (password.isEmpty) {
      return const SizedBox.shrink();
    }

    if (password.length >= 8) strength += 0.2;
    if (password.contains(RegExp(r'[A-Z]'))) strength += 0.2;
    if (password.contains(RegExp(r'[a-z]'))) strength += 0.2;
    if (password.contains(RegExp(r'[0-9]'))) strength += 0.2;
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) strength += 0.2;

    // Şifre gücü rengini belirle
    Color strengthColor = Colors.red;
    String strengthText = 'Zayıf';

    if (strength > 0.8) {
      strengthColor = Colors.green;
      strengthText = 'Güçlü';
    } else if (strength > 0.5) {
      strengthColor = Colors.orange;
      strengthText = 'Orta';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Şifre Gücü: $strengthText',
          style: TextStyle(
            color: strengthColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: AppDimensions.spacingS),
        LinearProgressIndicator(
          value: strength,
          backgroundColor: Colors.grey[300],
          valueColor: AlwaysStoppedAnimation<Color>(strengthColor),
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return AppButton(
      text: 'Şifre Değiştir',
      icon: AssetSvg.apple,
      isLoading: _isLoading,
      onPressed: _isLoading ? null : _changePassword,
      iconOnRight: true,
      isFullWidth: true,
    );
  }
}
