import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../Auth/data/service/service.dart';
import '../../../../core/network/config.dart';
import '../../../../core/services/navigaton_services.dart';
import '../../../../constant/custom_toast_notification.dart';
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
  bool _isDarkMode = false;
  bool _isNotificationsEnabled = true;

  // Renk temaları
  static const Color _systemColor = Color(0xFF2196F3); // Mavi
  static const Color _appearanceColor = Color(0xFF9C27B0); // Mor
  static const Color _notificationColor = Color(0xFFFF9800); // Turuncu
  static const Color _securityColor = Color(0xFF2E7D32); // Yeşil
  static const Color _aboutColor = Color(0xFF607D8B); // Gri-Mavi

  void _showComingSoonToast(String feature) {
    customToastNotification(
      context,
      '$feature özelliği yakında eklenecek!',
      ToastificationType.info,
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildGeneralSettings(),
              const SizedBox(height: 20),
              _buildAppearanceSettings(),
              const SizedBox(height: 20),
              _buildNotificationSettings(),
              const SizedBox(height: 20),
              _buildAboutSection(),
              const SizedBox(height: 24),
              _buildLogoutButton(),
              // NavBar için alt boşluk
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Colors.grey[800],
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIconContainer(IconData icon, Color color) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }

  Widget _buildSettingsCard({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.grey[100]!,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Column(children: children),
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  _buildIconContainer(icon, iconColor),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                            fontFamily: 'Inter',
                            letterSpacing: -0.2,
                          ),
                        ),
                        if (subtitle != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            subtitle,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[500],
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (trailing != null) trailing,
                ],
              ),
            ),
          ),
        ),
        if (showDivider)
          Divider(height: 1, color: Colors.grey[100], indent: 70),
      ],
    );
  }

  Widget _buildGeneralSettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Geri butonu + Sistem Ayarları başlığı
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => context.go('/profile'),
                child: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 16,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Sistem Ayarları',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.grey[800],
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
        ),
        _buildSettingsCard(
          children: [
            _buildSettingsTile(
              icon: Icons.cloud_sync_rounded,
              iconColor: _systemColor,
              title: 'Otomatik Senkronizasyon',
              subtitle: 'Veriler otomatik olarak senkronize edilir',
              trailing: Switch(
                value: true,
                onChanged: (value) {
                  _showComingSoonToast('Otomatik Senkronizasyon');
                },
                activeColor: _securityColor,
              ),
              onTap: () => _showComingSoonToast('Otomatik Senkronizasyon'),
            ),
            _buildSettingsTile(
              icon: Icons.storage_rounded,
              iconColor: _systemColor,
              title: 'Önbelleği Temizle',
              subtitle: 'Uygulama verilerini temizle',
              trailing: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.delete_outline_rounded, size: 20, color: Colors.red[400]),
              ),
              onTap: () {
                _showConfirmationDialog(
                  'Önbelleği Temizle',
                  'Önbelleği temizlemek istediğinize emin misiniz? Bu işlem tüm geçici verileri silecektir.',
                  onConfirm: () {
                    // Cache temizleme işlemi
                    CustomerSelectionSheet.clearCustomerCache();
                    GetListHandler.clearProductCache();
                    ProductSelectionSheet.clearProductCache();
                    HomeBloc.clearCache();
                    AccountingBloc.clearCache();
                    DailyReportBloc.clearCache();
                    
                    customToastNotification(
                      context,
                      'Önbellek başarıyla temizlendi!',
                      ToastificationType.success,
                    );
                  },
                );
              },
            ),
            _buildSettingsTile(
              icon: Icons.system_update_rounded,
              iconColor: _systemColor,
              title: 'Güncellemeleri Kontrol Et',
              trailing: Icon(Icons.chevron_right_rounded, color: Colors.grey[400], size: 24),
              onTap: () => _showComingSoonToast('Güncelleme Kontrolü'),
              showDivider: false,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAppearanceSettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Görünüm', Icons.palette_rounded, _appearanceColor),
        _buildSettingsCard(
          children: [
            _buildSettingsTile(
              icon: _isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
              iconColor: _appearanceColor,
              title: 'Karanlık Mod',
              trailing: Switch(
                value: _isDarkMode,
                onChanged: (value) {
                  _showComingSoonToast('Karanlık Mod');
                },
                activeColor: _securityColor,
              ),
              onTap: () => _showComingSoonToast('Karanlık Mod'),
              showDivider: false,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildNotificationSettings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Bildirimler', Icons.notifications_rounded, _notificationColor),
        _buildSettingsCard(
          children: [
            _buildSettingsTile(
              icon: Icons.notifications_active_rounded,
              iconColor: _notificationColor,
              title: 'Bildirimler',
              subtitle: 'Uygulama bildirimlerini yönet',
              trailing: Switch(
                value: _isNotificationsEnabled,
                onChanged: (value) {
                  _showComingSoonToast('Bildirim Ayarları');
                },
                activeColor: _securityColor,
              ),
              onTap: () => _showComingSoonToast('Bildirim Ayarları'),
              showDivider: _isNotificationsEnabled,
            ),
            if (_isNotificationsEnabled)
              _buildSettingsTile(
                icon: Icons.email_rounded,
                iconColor: _notificationColor,
                title: 'E-posta Bildirimleri',
                trailing: Switch(
                  value: true,
                  onChanged: (value) {
                    _showComingSoonToast('E-posta Bildirimleri');
                  },
                  activeColor: _securityColor,
                ),
                onTap: () => _showComingSoonToast('E-posta Bildirimleri'),
                showDivider: false,
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildAboutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Uygulama Hakkında', Icons.info_rounded, _aboutColor),
        _buildSettingsCard(
          children: [
            _buildSettingsTile(
              icon: Icons.new_releases_rounded,
              iconColor: _aboutColor,
              title: 'Sürüm',
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _aboutColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '1.0.0',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _aboutColor,
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
              ),
            ),
            _buildSettingsTile(
              icon: Icons.privacy_tip_rounded,
              iconColor: _aboutColor,
              title: 'Gizlilik Politikası',
              trailing: Icon(Icons.chevron_right_rounded, color: Colors.grey[400], size: 24),
              onTap: () => _launchUrl('https://www.easytradetr.com/privacy-policy'),
            ),
            _buildSettingsTile(
              icon: Icons.article_rounded,
              iconColor: _aboutColor,
              title: 'Kullanım Koşulları',
              trailing: Icon(Icons.chevron_right_rounded, color: Colors.grey[400], size: 24),
              onTap: () => _launchUrl('https://www.easytradetr.com/terms-of-use'),
            ),
            _buildSettingsTile(
              icon: Icons.description_rounded,
              iconColor: _aboutColor,
              title: 'Kullanıcı Sözleşmesi',
              trailing: Icon(Icons.chevron_right_rounded, color: Colors.grey[400], size: 24),
              onTap: () => _launchUrl('https://www.easytradetr.com/user-agreement'),
            ),
            _buildSettingsTile(
              icon: Icons.support_agent_rounded,
              iconColor: _aboutColor,
              title: 'Yardım & Destek',
              trailing: Icon(Icons.chevron_right_rounded, color: Colors.grey[400], size: 24),
              onTap: () => _launchUrl('https://www.easytradetr.com/contact'),
              showDivider: false,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLogoutButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.red[500]!, Colors.red[600]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.red.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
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
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout_rounded, color: Colors.white, size: 22),
              SizedBox(width: 10),
              Text(
                'Çıkış Yap',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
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
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.warning_amber_rounded, color: Colors.orange[600], size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
              ),
            ],
          ),
          content: Text(
            message,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'İptal',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                if (onConfirm != null) {
                  onConfirm();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _securityColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              ),
              child: const Text(
                'Onayla',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
