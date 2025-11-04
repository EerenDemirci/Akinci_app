import 'package:flutter/material.dart';
import '../../../../widgets/app_card.dart';
import '../../../../constant/app_dimensions.dart';
import '../../../../config/theme/colors.dart';
import 'package:go_router/go_router.dart';
import '../../../Auth/data/service/service.dart';
import '../../../../core/network/config.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isDarkMode = true;
  bool _isNotificationsEnabled = true;
  bool _isBiometricEnabled = false;
  String _selectedLanguage = 'Türkçe';
  double _textSize = 1.0;

  final List<String> _languages = ['Türkçe', 'English', 'Español', 'Français', 'Deutsch'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ayarlar'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.go('/home');
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.paddingL),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfileSection(),
            SizedBox(height: AppDimensions.spacingXL),
            _buildGeneralSettings(),
            SizedBox(height: AppDimensions.spacingXL),
            _buildAppearanceSettings(),
            SizedBox(height: AppDimensions.spacingXL),
            _buildNotificationSettings(),
            SizedBox(height: AppDimensions.spacingXL),
            _buildSecuritySettings(),
            SizedBox(height: AppDimensions.spacingXL),
            _buildAboutSection(),
            SizedBox(height: AppDimensions.spacingXL),
            _buildLogoutButton(),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppDimensions.paddingM),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  Widget _buildProfileSection() {
    return AppCard(
      child: Column(
        children: [
          ListTile(
            contentPadding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingL),
            leading: CircleAvatar(
              radius: 30,
              backgroundColor: AppColors.primary,
              child: const Icon(
                Icons.person,
                color: Colors.white,
                size: 32,
              ),
            ),
            title: Text(
              'John Doe',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            subtitle: Text(
              'john.doe@example.com',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            trailing: IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () {
                // Navigate to profile edit page
                context.go('/profile');
              },
            ),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.vpn_key),
            title: const Text('Hesap Bilgileri'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // Navigate to account information
              context.go('/profile');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildGeneralSettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Genel'),
        AppCard(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.language),
                title: const Text('Dil'),
                trailing: DropdownButton<String>(
                  value: _selectedLanguage,
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      setState(() {
                        _selectedLanguage = newValue;
                      });
                    }
                  },
                  items: _languages
                      .map<DropdownMenuItem<String>>(
                        (String value) => DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        ),
                      )
                      .toList(),
                  underline: const SizedBox(),
                ),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.cloud_sync),
                title: const Text('Otomatik Senkronizasyon'),
                trailing: Switch(
                  value: true,
                  onChanged: (value) {
                    // Toggle auto sync
                  },
                  activeColor: AppColors.primary,
                ),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.storage),
                title: const Text('Önbelleği Temizle'),
                subtitle: const Text('125 MB'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline),
                  onPressed: () {
                    // Clear cache
                    _showConfirmationDialog(
                      'Önbelleği Temizle',
                      'Önbelleği temizlemek istediğinize emin misiniz?',
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAppearanceSettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Görünüm'),
        AppCard(
          child: Column(
            children: [
              ListTile(
                leading: Icon(_isDarkMode ? Icons.dark_mode : Icons.light_mode),
                title: const Text('Karanlık Mod'),
                trailing: Switch(
                  value: _isDarkMode,
                  onChanged: (value) {
                    setState(() {
                      _isDarkMode = value;
                    });
                  },
                  activeColor: AppColors.primary,
                ),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.text_fields),
                title: const Text('Metin Boyutu'),
                subtitle: Slider(
                  value: _textSize,
                  min: 0.8,
                  max: 1.2,
                  divisions: 4,
                  label: _getTextSizeLabel(),
                  onChanged: (value) {
                    setState(() {
                      _textSize = value;
                    });
                  },
                  activeColor: AppColors.primary,
                ),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.color_lens),
                title: const Text('Tema Rengi'),
                trailing: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                onTap: () {
                  // Open color picker
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _getTextSizeLabel() {
    if (_textSize <= 0.8) return 'Küçük';
    if (_textSize <= 0.9) return 'Normal-';
    if (_textSize <= 1.0) return 'Normal';
    if (_textSize <= 1.1) return 'Büyük';
    return 'Çok Büyük';
  }

  Widget _buildNotificationSettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Bildirimler'),
        AppCard(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.notifications),
                title: const Text('Bildirimler'),
                trailing: Switch(
                  value: _isNotificationsEnabled,
                  onChanged: (value) {
                    setState(() {
                      _isNotificationsEnabled = value;
                    });
                  },
                  activeColor: AppColors.primary,
                ),
              ),
              if (_isNotificationsEnabled) ...[
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.email_outlined),
                  title: const Text('E-posta Bildirimleri'),
                  trailing: Switch(
                    value: true,
                    onChanged: (value) {
                      // Toggle email notifications
                    },
                    activeColor: AppColors.primary,
                  ),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.push_pin_outlined),
                  title: const Text('Anlık Bildirimler'),
                  trailing: Switch(
                    value: true,
                    onChanged: (value) {
                      // Toggle push notifications
                    },
                    activeColor: AppColors.primary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSecuritySettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Güvenlik'),
        AppCard(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.fingerprint),
                title: const Text('Biyometrik Kimlik Doğrulama'),
                trailing: Switch(
                  value: _isBiometricEnabled,
                  onChanged: (value) {
                    setState(() {
                      _isBiometricEnabled = value;
                    });
                  },
                  activeColor: AppColors.primary,
                ),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.lock_outline),
                title: const Text('Şifreyi Değiştir'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // Navigate to change password
                  context.push('/change-password');
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.verified_user_outlined),
                title: const Text('İki Faktörlü Doğrulama'),
                trailing: Switch(
                  value: false,
                  onChanged: (value) {
                    // Toggle 2FA
                  },
                  activeColor: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAboutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Uygulama Hakkında'),
        AppCard(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('Sürüm'),
                trailing: const Text('1.0.0'),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.policy_outlined),
                title: const Text('Gizlilik Politikası'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // Open privacy policy
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.description_outlined),
                title: const Text('Kullanım Koşulları'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // Open terms of service
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.help_outline),
                title: const Text('Yardım & Destek'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // Open help & support
                  context.push('/help-support');
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        icon: const Icon(Icons.logout),
        label: const Text('Çıkış Yap'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          padding: EdgeInsets.all(AppDimensions.paddingL),
        ),
        onPressed: () {
          _showConfirmationDialog(
            'Çıkış Yap',
            'Hesabınızdan çıkış yapmak istediğinize emin misiniz?',
            onConfirm: () async {
              // Logout API çağrısı yap
              final authService = AuthService();
              await authService.logout();
              
              // Local storage'ı temizle
              await Config.storage.deleteAll();
              
              // Splash sayfasına yönlendir
              if (context.mounted) {
                context.go('/login');
              }
            },
          );
        },
      ),
    );
  }

  Future<void> _showConfirmationDialog(
    String title,
    String message, {
    VoidCallback? onConfirm,
  }) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(message),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('İptal'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Onay'),
              onPressed: () {
                Navigator.of(context).pop();
                if (onConfirm != null) {
                  onConfirm();
                }
              },
            ),
          ],
        );
      },
    );
  }
}
