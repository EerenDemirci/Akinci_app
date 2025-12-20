import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:synclist/src/core/services/navigaton_services.dart';
import 'package:synclist/src/features/Auth/data/service/service.dart';
import 'package:synclist/src/features/FastSale/presentation/widgets/customer_selection_sheet.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/fastSaleBloc/handler/get_list_handler.dart';
import 'package:synclist/src/features/Invoice/presentation/widgets/product_selection_sheet.dart';
import 'package:synclist/src/features/Home/presentation/bloc/home_bloc.dart';
import 'package:synclist/src/features/Accounting/presentation/bloc/accounting_bloc.dart';
import 'package:synclist/src/features/DailyReport/presentation/blocs/daily_report_bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/repository/settings_repository.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Profile Header Card - SharedPreferences'ten veri oku
              FutureBuilder<Map<String, String?>>(
                future: _loadUserData(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const _ProfileLoadingCard();
                  }
                  if (snapshot.hasError || !snapshot.hasData) {
                    return _ProfileErrorCard(
                      message: 'Kullanıcı bilgileri yüklenemedi',
                    );
                  }
                  final userData = snapshot.data!;
                  return _ProfileCard(
                    name: userData['name'] ?? 'Kullanıcı',
                    email: userData['email'] ?? '',
                    avatar: userData['avatar'] ?? '',
                    theme: theme,
                  );
                },
              ),
              const SizedBox(height: 24),

              // Edit Profile Button
              _EditProfileButton(theme: theme),
              const SizedBox(height: 32),

              // Menu Options
              _MenuSection(
                theme: theme,
                onLanguageChanged: () {
                  if (mounted) setState(() {});
                },
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Future<Map<String, String?>> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'name': prefs.getString('user_name'),
      'email': prefs.getString('user_email'),
      'avatar': prefs.getString('user_avatar'),
    };
  }
}

class _ProfileCard extends StatelessWidget {
  final String name;
  final String email;
  final String avatar;
  final AdaptiveThemeManager<ThemeData> theme;

  const _ProfileCard({
    required this.name,
    required this.email,
    required this.avatar,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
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
          // Avatar
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF2E7D32),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF2E7D32).withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: avatar.isNotEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: Image.network(
                      avatar.startsWith('http') ? avatar : Config.fileUrl + avatar,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => _DefaultAvatar(name: name),
                    ),
                  )
                : _DefaultAvatar(name: name),
          ),
          const SizedBox(height: 16),

          // User Name
          Text(
            name,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),

          // Email
          if (email.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF2E7D32).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                email,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF2E7D32),
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
                textAlign: TextAlign.center,
              ),
            ),
        ],
      ),
    );
  }
}

class _DefaultAvatar extends StatelessWidget {
  final String name;

  const _DefaultAvatar({required this.name});

  @override
  Widget build(BuildContext context) {
    final initials = _getInitials();
    return Center(
      child: Text(
        initials,
        style: const TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          fontFamily: 'Inter',
          letterSpacing: -0.2,
        ),
      ),
    );
  }

  String _getInitials() {
    if (name.isEmpty) return 'U';
    
    final parts = name.trim().split(' ');
    if (parts.length == 1) {
      return parts[0][0].toUpperCase();
    }
    
    String initials = '';
    initials += parts[0][0].toUpperCase();
    initials += parts[parts.length - 1][0].toUpperCase();
    
    return initials;
  }
}

class _ProfileLoadingCard extends StatelessWidget {
  const _ProfileLoadingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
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
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey[200],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: 150,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: 200,
            height: 16,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileErrorCard extends StatelessWidget {
  final String message;

  const _ProfileErrorCard({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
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
          const Icon(
            Icons.error_outline,
            size: 48,
            color: Colors.red,
          ),
          const SizedBox(height: 16),
          const Text(
            'Hata',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style:  TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
              fontFamily: 'Inter',
              letterSpacing: -0.2
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _EditProfileButton extends StatelessWidget {
  final AdaptiveThemeManager<ThemeData> theme;

  const _EditProfileButton({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFF2E7D32),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2E7D32).withOpacity(0.3),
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
            context.push('/edit-profile');
          },
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.edit_rounded,
                  color: Colors.white,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  LocaleKeys.editProfile.tr(),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuSection extends StatelessWidget {
  final AdaptiveThemeManager<ThemeData> theme;
  final VoidCallback? onLanguageChanged;

  const _MenuSection({
    required this.theme,
    this.onLanguageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocaleKeys.account.tr(),
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 16),
        _MenuOption(
          theme: theme,
          title: LocaleKeys.settings.tr(),
          subtitle: LocaleKeys.manageAppSettings.tr(),
          icon: AssetSvg.setting.svg(
            height: 24,
            width: 24,
            colorFilter: ColorFilter.mode(
              AppColors.info,
              BlendMode.srcIn,
            ),
          ),
          onTap: () {
            context.go('/settings');
          },
        ),
        const SizedBox(height: 12),
        FutureBuilder<String>(
          future: _getCurrentLanguageSubtitle(context),
          builder: (context, snapshot) {
            return _MenuOption(
              theme: theme,
              title: LocaleKeys.language.tr(),
              subtitle: snapshot.data ?? 'English',
              icon: Icon(
                Icons.language_rounded,
                size: 24,
                color: AppColors.info,
              ),
              onTap: () {
                _showLanguageDialog(context, onLanguageChanged);
              },
            );
          },
        ),
        const SizedBox(height: 12),
        _MenuOption(
          theme: theme,
          title: LocaleKeys.helpCenter.tr(),
          subtitle: LocaleKeys.supportAndFaq.tr(),
          icon: AssetSvg.help.svg(
            height: 24,
            width: 24,
            colorFilter: ColorFilter.mode(
              AppColors.info,
              BlendMode.srcIn,
            ),
          ),
          onTap: () {
            _showHelpCenterSheet(context);
          },
        ),
        const SizedBox(height: 24),
        
        // Güvenlik Bölümü
        const Text(
          'Güvenlik',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 16),
        _MenuOption(
          theme: theme,
          title: 'Şifreyi Değiştir',
          subtitle: 'Hesap şifrenizi güncelleyin',
          icon: Icon(
            Icons.lock_rounded,
            size: 24,
            color: AppColors.primary,
          ),
          onTap: () {
            context.push('/change-password');
          },
        ),
        const SizedBox(height: 12),
        _MenuOption(
          theme: theme,
          title: 'Biyometrik Kimlik',
          subtitle: 'Parmak izi veya yüz tanıma ile giriş',
          icon: Icon(
            Icons.fingerprint_rounded,
            size: 24,
            color: AppColors.primary,
          ),
          onTap: () {
            _showComingSoonToast(context, 'Biyometrik Kimlik');
          },
        ),
        const SizedBox(height: 12),
        _MenuOption(
          theme: theme,
          title: 'İki Faktörlü Doğrulama',
          subtitle: 'Hesabınızı daha güvenli hale getirin',
          icon: Icon(
            Icons.verified_user_rounded,
            size: 24,
            color: AppColors.primary,
          ),
          onTap: () {
            _showComingSoonToast(context, 'İki Faktörlü Doğrulama');
          },
        ),
        const SizedBox(height: 24),
        Text(
          LocaleKeys.general.tr(),
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            fontFamily: 'Inter',
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 16),
        _MenuOption(
          theme: theme,
          title: LocaleKeys.logout2.tr(),
          subtitle: LocaleKeys.logoutDescription.tr(),
          icon: Icon(
            Icons.logout_rounded,
            size: 24,
            color: AppColors.error,
          ),
          showArrow: false,
          onTap: () {
            _showLogoutDialog(context);
          },
        ),
      ],
    );
  }

  Future<String> _getCurrentLanguageSubtitle(BuildContext context) async {
    final currentLocale = await Config.storage.read(key: 'accept-language');
    // Varsayılan dil Türkçe
    return (currentLocale == null || currentLocale == 'tr') ? 'Türkçe' : 'English';
  }

  void _showComingSoonToast(BuildContext context, String feature) {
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

  void _showHelpCenterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Handle bar
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                
                // Title
                const Text(
                  'Yardım Merkezi',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                    fontFamily: 'Inter',
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Size nasıl yardımcı olabiliriz?',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 24),
                
                // İletişim Seçenekleri
                Row(
                  children: [
                    // WhatsApp
                    Expanded(
                      child: _buildContactButton(
                        icon: Icons.chat_rounded,
                        title: 'WhatsApp',
                        subtitle: 'Hızlı destek',
                        color: const Color(0xFF25D366),
                        onTap: () {
                          Navigator.pop(context);
                          _launchUrl('https://wa.me/905446752297');
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Telefon
                    Expanded(
                      child: _buildContactButton(
                        icon: Icons.phone_rounded,
                        title: 'Ara',
                        subtitle: '0216 606 6282',
                        color: const Color(0xFF2196F3),
                        onTap: () {
                          Navigator.pop(context);
                          _launchUrl('tel:+902166066282');
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                
                // Ofisler Başlığı
                const Text(
                  'Ofislerimiz',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                    fontFamily: 'Inter',
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 12),
                
                // Ataşehir Ofis
                _buildOfficeCard(
                  title: 'Ataşehir Ofis',
                  subtitle: 'Ana Merkez',
                  address: 'Barbaros mahallesi\nBegonya sok. A+live TOWER\nno:7 iç kapı no:1\nAtaşehir/İSTANBUL',
                  onTap: () {
                    Navigator.pop(context);
                    _launchUrl('https://maps.google.com/?q=Barbaros+mahallesi+Begonya+sok+A+live+TOWER+Ataşehir+İstanbul');
                  },
                ),
                const SizedBox(height: 12),
                
                // Pendik Ofis
                _buildOfficeCard(
                  title: 'Pendik Ofis',
                  subtitle: 'Şube Ofis',
                  address: 'Velibaba mahallesi Narin sokak\nno:1 daire:1\nPendik/İSTANBUL',
                  onTap: () {
                    Navigator.pop(context);
                    _launchUrl('https://maps.google.com/?q=Velibaba+mahallesi+Narin+sokak+Pendik+İstanbul');
                  },
                ),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContactButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Column(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: color,
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
                fontFamily: 'Inter',
                letterSpacing: -0.2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOfficeCard({
    required String title,
    required String subtitle,
    required String address,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.business_rounded,
                color: AppColors.primary,
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    address,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[600],
                      fontFamily: 'Inter',
                      letterSpacing: -0.2,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.location_on_rounded,
              color: AppColors.primary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, VoidCallback? onLanguageChanged) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return FutureBuilder<String?>(
          future: Config.storage.read(key: 'accept-language'),
          builder: (context, snapshot) {
            final currentLocale = snapshot.data;

            return Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Header
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Dil Seçin',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                              fontFamily: 'Inter',
                              letterSpacing: -0.2,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Navigator.of(context).pop(),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.grey[100],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.close,
                                size: 18,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                    // Content
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _LanguageOption(
                            title: 'Türkçe',
                            isSelected: currentLocale == null || currentLocale == 'tr',
                            onTap: () async {
                              await Config.storage.write(key: 'accept-language', value: 'tr');
                              EasyLocalization.of(context)?.setLocale(const Locale('tr'));
                              // ignore: use_build_context_synchronously
                              SettingsRepository().changeUserPrefferedLanguage("tr");
                              // ignore: use_build_context_synchronously
                              Navigator.of(context).pop();
                              onLanguageChanged?.call();
                            },
                          ),
                          const SizedBox(height: 12),
                          _LanguageOption(
                            title: 'English',
                            isSelected: currentLocale == 'en',
                            onTap: () async {
                              await Config.storage.write(key: 'accept-language', value: 'en');
                              // ignore: use_build_context_synchronously
                              EasyLocalization.of(context)?.setLocale(const Locale('en'));
                              SettingsRepository().changeUserPrefferedLanguage("en");
                              // ignore: use_build_context_synchronously
                              Navigator.of(context).pop();
                              onLanguageChanged?.call();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
          title: Text(
            LocaleKeys.logout2.tr(),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          content: Text(
            LocaleKeys.logoutDescriptionQuestion.tr(),
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
              fontFamily: 'Inter',
              letterSpacing: -0.2,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                LocaleKeys.cancel.tr(),
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                // Dialog'u kapat
                Navigator.of(context).pop();
                
                // Kısa bir delay ile dialog'un tamamen kapanmasını bekle
                await Future.delayed(const Duration(milliseconds: 100));
                
                // Logout API çağrısı yap
                final authService = AuthService();
                await authService.logout();
                
                // TÜM cache'leri temizle (güvenlik için - farklı kullanıcı verileri görünmemeli)
                CustomerSelectionSheet.clearCustomerCache();
                GetListHandler.clearProductCache();
                ProductSelectionSheet.clearProductCache();
                HomeBloc.clearCache();
                AccountingBloc.clearCache();
                DailyReportBloc.clearCache();
                
                // Local storage'ı temizle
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
                  
                  // Alternatif yöntem: Eğer go() çalışmazsa pushAndRemoveUntil kullan
                  if (rootContext.mounted) {
                    // Router'ın refresh edilmesini sağla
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
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                LocaleKeys.logout2.tr(),
                style: const TextStyle(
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

class _MenuOption extends StatelessWidget {
  final AdaptiveThemeManager<ThemeData> theme;
  final String title;
  final String subtitle;
  final Widget icon;
  final VoidCallback onTap;
  final bool showArrow;

  const _MenuOption({
    required this.theme,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(child: icon),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                          fontFamily: 'Inter',
                          letterSpacing: -0.2,
                        ),
                      ),
                    ],
                  ),
                ),
                if (showArrow)
                  const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16,
                    color: AppColors.textTertiary,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageOption({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2E7D32).withOpacity(0.1) : Colors.grey[50],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFF2E7D32) : Colors.grey[200]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? const Color(0xFF2E7D32) : Colors.grey[300],
              ),
              child: Center(
                child: isSelected
                    ? const Icon(
                        Icons.check,
                        size: 16,
                        color: Colors.white,
                      )
                    : const SizedBox.shrink(),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected ? const Color(0xFF2E7D32) : Colors.black87,
                  fontFamily: 'Inter',
                  letterSpacing: -0.2,
                ),
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                size: 20,
                color: Color(0xFF2E7D32),
              ),
          ],
        ),
      ),
    );
  }
}
