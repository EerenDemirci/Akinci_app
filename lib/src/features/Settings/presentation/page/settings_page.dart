import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../Auth/data/service/service.dart';
import '../../../../core/network/config.dart';
import '../../../../core/services/navigaton_services.dart';
import '../../../FastSale/presentation/widgets/customer_selection_sheet.dart';
import '../../../FastSale/presentation/Blocs/fastSaleBloc/handler/get_list_handler.dart';
import '../../../Invoice/presentation/widgets/product_selection_sheet.dart';
import '../../../Home/presentation/bloc/home_bloc.dart';
import '../../../Accounting/presentation/bloc/accounting_bloc.dart';
import '../../../DailyReport/presentation/blocs/daily_report_bloc.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isDarkMode = true;
  bool _isNotificationsEnabled = true;
  bool _isBiometricEnabled = false;
  double _textSize = 1.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildGeneralSettings(),
              const SizedBox(height: 24),
              _buildAppearanceSettings(),
              const SizedBox(height: 24),
              _buildNotificationSettings(),
              const SizedBox(height: 24),
              _buildSecuritySettings(),
              const SizedBox(height: 24),
              _buildAboutSection(),
              const SizedBox(height: 24),
              _buildLogoutButton(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildGeneralSettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Sistem Ayarları'),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.grey[200]!,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.cloud_sync, size: 20),
                title: const Text('Otomatik Senkronizasyon', style: TextStyle(fontSize: 15)),
                subtitle: const Text('Veriler otomatik olarak senkronize edilir', style: TextStyle(fontSize: 13)),
                trailing: Switch(
                  value: true,
                  onChanged: (value) {
                    // Toggle auto sync
                  },
                  activeColor: const Color(0xFF2E7D32),
                ),
              ),
              Divider(height: 1, color: Colors.grey[200]),
              ListTile(
                leading: const Icon(Icons.storage, size: 20),
                title: const Text('Önbelleği Temizle', style: TextStyle(fontSize: 15)),
                subtitle: const Text('125 MB', style: TextStyle(fontSize: 13)),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, size: 20),
                  onPressed: () {
                    _showConfirmationDialog(
                      'Önbelleği Temizle',
                      'Önbelleği temizlemek istediğinize emin misiniz?',
                    );
                  },
                ),
              ),
              Divider(height: 1, color: Colors.grey[200]),
              ListTile(
                leading: const Icon(Icons.update, size: 20),
                title: const Text('Güncellemeleri Kontrol Et', style: TextStyle(fontSize: 15)),
                trailing: const Icon(Icons.chevron_right, size: 20),
                onTap: () {
                  // Check for updates
                },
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
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.grey[200]!,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              ListTile(
                leading: Icon(_isDarkMode ? Icons.dark_mode : Icons.light_mode, size: 20),
                title: const Text('Karanlık Mod', style: TextStyle(fontSize: 15)),
                trailing: Switch(
                  value: _isDarkMode,
                  onChanged: (value) {
                    setState(() {
                      _isDarkMode = value;
                    });
                  },
                  activeColor: const Color(0xFF2E7D32),
                ),
              ),
              Divider(height: 1, color: Colors.grey[200]),
              ListTile(
                leading: const Icon(Icons.text_fields, size: 20),
                title: const Text('Metin Boyutu', style: TextStyle(fontSize: 15)),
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
                  activeColor: const Color(0xFF2E7D32),
                ),
              ),
              Divider(height: 1, color: Colors.grey[200]),
              ListTile(
                leading: const Icon(Icons.color_lens, size: 20),
                title: const Text('Tema Rengi', style: TextStyle(fontSize: 15)),
                trailing: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E7D32),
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
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.grey[200]!,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.notifications, size: 20),
                title: const Text('Bildirimler', style: TextStyle(fontSize: 15)),
                trailing: Switch(
                  value: _isNotificationsEnabled,
                  onChanged: (value) {
                    setState(() {
                      _isNotificationsEnabled = value;
                    });
                  },
                  activeColor: const Color(0xFF2E7D32),
                ),
              ),
              if (_isNotificationsEnabled) ...[
                Divider(height: 1, color: Colors.grey[200]),
                ListTile(
                  leading: const Icon(Icons.email_outlined, size: 20),
                  title: const Text('E-posta Bildirimleri', style: TextStyle(fontSize: 15)),
                  trailing: Switch(
                    value: true,
                    onChanged: (value) {
                      // Toggle email notifications
                    },
                    activeColor: const Color(0xFF2E7D32),
                  ),
                ),
                Divider(height: 1, color: Colors.grey[200]),
                ListTile(
                  leading: const Icon(Icons.push_pin_outlined, size: 20),
                  title: const Text('Anlık Bildirimler', style: TextStyle(fontSize: 15)),
                  trailing: Switch(
                    value: true,
                    onChanged: (value) {
                      // Toggle push notifications
                    },
                    activeColor: const Color(0xFF2E7D32),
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
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.grey[200]!,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.fingerprint, size: 20),
                title: const Text('Biyometrik Kimlik Doğrulama', style: TextStyle(fontSize: 15)),
                trailing: Switch(
                  value: _isBiometricEnabled,
                  onChanged: (value) {
                    setState(() {
                      _isBiometricEnabled = value;
                    });
                  },
                  activeColor: const Color(0xFF2E7D32),
                ),
              ),
              Divider(height: 1, color: Colors.grey[200]),
              ListTile(
                leading: const Icon(Icons.lock_outline, size: 20),
                title: const Text('Şifreyi Değiştir', style: TextStyle(fontSize: 15)),
                trailing: const Icon(Icons.chevron_right, size: 20),
                onTap: () {
                  context.push('/change-password');
                },
              ),
              Divider(height: 1, color: Colors.grey[200]),
              ListTile(
                leading: const Icon(Icons.verified_user_outlined, size: 20),
                title: const Text('İki Faktörlü Doğrulama', style: TextStyle(fontSize: 15)),
                trailing: Switch(
                  value: false,
                  onChanged: (value) {
                    // Toggle 2FA
                  },
                  activeColor: const Color(0xFF2E7D32),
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
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.grey[200]!,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.info_outline, size: 20),
                title: const Text('Sürüm', style: TextStyle(fontSize: 15)),
                trailing: const Text('1.0.0', style: TextStyle(fontSize: 15)),
              ),
              Divider(height: 1, color: Colors.grey[200]),
              ListTile(
                leading: const Icon(Icons.policy_outlined, size: 20),
                title: const Text('Gizlilik Politikası', style: TextStyle(fontSize: 15)),
                trailing: const Icon(Icons.chevron_right, size: 20),
                onTap: () {
                  // Open privacy policy
                },
              ),
              Divider(height: 1, color: Colors.grey[200]),
              ListTile(
                leading: const Icon(Icons.description_outlined, size: 20),
                title: const Text('Kullanım Koşulları', style: TextStyle(fontSize: 15)),
                trailing: const Icon(Icons.chevron_right, size: 20),
                onTap: () {
                  // Open terms of service
                },
              ),
              Divider(height: 1, color: Colors.grey[200]),
              ListTile(
                leading: const Icon(Icons.help_outline, size: 20),
                title: const Text('Yardım & Destek', style: TextStyle(fontSize: 15)),
                trailing: const Icon(Icons.chevron_right, size: 20),
                onTap: () {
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
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.red[600],
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.red.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: GestureDetector(
        onTap: () {
          _showConfirmationDialog(
            'Çıkış Yap',
            'Hesabınızdan çıkış yapmak istediğinize emin misiniz?',
            onConfirm: () async {
              // Dialog'un kapanmasını bekle
              await Future.delayed(const Duration(milliseconds: 100));
              
              final authService = AuthService();
              await authService.logout();
              
              // TÜM cache'leri temizle (güvenlik için - farklı kullanıcı verileri görünmemeli)
              CustomerSelectionSheet.clearCustomerCache();
              GetListHandler.clearProductCache();
              ProductSelectionSheet.clearProductCache();
              HomeBloc.clearCache();
              AccountingBloc.clearCache();
              DailyReportBloc.clearCache();
              
              await Config.storage.deleteAll();
              
              // Root navigator kullanarak login sayfasına yönlendir
              // ShellRoute içinden çıkmak için root navigator gerekli
              final navService = NavigationService();
              
              // Root navigator key üzerinden yönlendirme yap
              if (navService.navigatorKey.currentContext != null) {
                final rootContext = navService.navigatorKey.currentContext!;
                final router = GoRouter.of(rootContext);
                
                // Tüm navigasyon stack'ini temizle ve login sayfasına git
                router.go('/login');
                
                // Router'ın refresh edilmesini sağla
                if (rootContext.mounted) {
                  router.refresh();
                }
              } else {
                // Fallback: WidgetsBinding kullanarak root context'e eriş
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  final navService2 = NavigationService();
                  if (navService2.navigatorKey.currentContext != null) {
                    final rootContext = navService2.navigatorKey.currentContext!;
                    GoRouter.of(rootContext).go('/login');
                  }
                });
              }
            },
          );
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.logout, color: Colors.white, size: 20),
            SizedBox(width: 8),
            Text(
              'Çıkış Yap',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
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
