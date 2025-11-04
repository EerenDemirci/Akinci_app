import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:synclist/src/features/Settings/presentation/Blocs/bloc/get_user_bloc.dart';
import 'package:synclist/src/features/Auth/data/service/service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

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
      backgroundColor: theme.theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          LocaleKeys.profile.tr(),
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: theme.theme.textTheme.displayLarge?.color,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          children: [
            // Profile Header Card
            BlocBuilder<GetUserBloc, GetUserState>(
              builder: (context, state) {
                return state.maybeWhen(
                  orElse: () => const _ProfileLoadingCard(),
                  loading: () => const _ProfileLoadingCard(),
                  loaded: (user) => _ProfileCard(user: user, theme: theme),
                );
              },
            ),
            SizedBox(height: 24.h),

            // Edit Profile Button
            _EditProfileButton(theme: theme),
            SizedBox(height: 32.h),

            // Menu Options
            _MenuSection(
              theme: theme,
              onLanguageChanged: () {
                if (mounted) setState(() {});
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  final dynamic user;
  final AdaptiveThemeManager<ThemeData> theme;

  const _ProfileCard({required this.user, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: theme.theme.cardColor,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: theme.theme.shadowColor.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Avatar
          Container(
            width: 100.w,
            height: 100.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primary,
                  AppColors.primaryLight2,
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: user.avatar != null && user.avatar!.isNotEmpty
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(50.r),
                    child: Image.network(
                      Config.fileUrl + user.avatar!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => _DefaultAvatar(user: user),
                    ),
                  )
                : _DefaultAvatar(user: user),
          ),
          SizedBox(height: 16.h),

          // User Name
          Text(
            '${user.firstname ?? ''} ${user.lastname ?? ''}'.trim(),
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.w700,
              color: theme.theme.textTheme.displayLarge?.color,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8.h),

          // Email
          if (user.email != null)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                user.email!,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primary,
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
  final dynamic user;

  const _DefaultAvatar({required this.user});

  @override
  Widget build(BuildContext context) {
    final initials = _getInitials();
    return Center(
      child: Text(
        initials,
        style: TextStyle(
          fontSize: 36.sp,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }

  String _getInitials() {
    final firstName = user.firstname ?? '';
    final lastName = user.lastname ?? '';

    String initials = '';
    if (firstName.isNotEmpty) initials += firstName[0];
    if (lastName.isNotEmpty) initials += lastName[0];

    return initials.toUpperCase();
  }
}

class _ProfileLoadingCard extends StatelessWidget {
  const _ProfileLoadingCard();

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: theme.theme.cardColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          Container(
            width: 100.w,
            height: 100.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.grey200,
            ),
          ),
          SizedBox(height: 16.h),
          Container(
            width: 150.w,
            height: 24.h,
            decoration: BoxDecoration(
              color: AppColors.grey200,
              borderRadius: BorderRadius.circular(12.r),
            ),
          ),
          SizedBox(height: 8.h),
          Container(
            width: 200.w,
            height: 16.h,
            decoration: BoxDecoration(
              color: AppColors.grey200,
              borderRadius: BorderRadius.circular(8.r),
            ),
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
      height: 56.h,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            AppColors.primary,
            AppColors.primaryLight2,
          ],
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16.r),
          onTap: () {
            context.push('/edit-profile');
          },
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.edit_rounded,
                  color: Colors.white,
                  size: 20.r,
                ),
                SizedBox(width: 8.w),
                Text(
                  LocaleKeys.editProfile.tr(),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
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
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: theme.theme.textTheme.displayLarge?.color,
          ),
        ),
        SizedBox(height: 16.h),
        _MenuOption(
          theme: theme,
          title: LocaleKeys.settings.tr(),
          subtitle: LocaleKeys.manageAppSettings.tr(),
          icon: AssetSvg.setting.svg(
            height: 24.r,
            width: 24.r,
            colorFilter: ColorFilter.mode(
              AppColors.primary,
              BlendMode.srcIn,
            ),
          ),
          onTap: () {
            // TODO: Navigate to settings
          },
        ),
        SizedBox(height: 12.h),
        FutureBuilder<String>(
          future: _getCurrentLanguageSubtitle(context),
          builder: (context, snapshot) {
            return _MenuOption(
              theme: theme,
              title: LocaleKeys.language.tr(),
              subtitle: snapshot.data ?? 'English',
              icon: Icon(
                Icons.language_rounded,
                size: 24.r,
                color: AppColors.info,
              ),
              onTap: () {
                _showLanguageDialog(context, onLanguageChanged);
              },
            );
          },
        ),
        SizedBox(height: 12.h),
        _MenuOption(
          theme: theme,
          title: LocaleKeys.helpCenter.tr(),
          subtitle: LocaleKeys.supportAndFaq.tr(),
          icon: AssetSvg.help.svg(
            height: 24.r,
            width: 24.r,
            colorFilter: ColorFilter.mode(
              AppColors.info,
              BlendMode.srcIn,
            ),
          ),
          onTap: () {
            // TODO: Navigate to help center
          },
        ),
        SizedBox(height: 24.h),
        Text(
          LocaleKeys.general.tr(),
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: theme.theme.textTheme.displayLarge?.color,
          ),
        ),
        SizedBox(height: 16.h),
        _MenuOption(
          theme: theme,
          title: LocaleKeys.logout2.tr(),
          subtitle: LocaleKeys.logoutDescription.tr(),
          icon: Icon(
            Icons.logout_rounded,
            size: 24.r,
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
    return currentLocale == 'tr' ? 'Türkçe' : 'English';
  }

  void _showLanguageDialog(BuildContext context, VoidCallback? onLanguageChanged) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return FutureBuilder<String?>(
          future: Config.storage.read(key: 'accept-language'),
          builder: (context, snapshot) {
            final currentLocale = snapshot.data;

            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              title: Text(
                LocaleKeys.language.tr(),
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _LanguageOption(
                    title: 'Türkçe',
                    isSelected: currentLocale == 'tr',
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
                  SizedBox(height: 8.h),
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
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text(
                    LocaleKeys.cancel.tr(),
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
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
            borderRadius: BorderRadius.circular(16.r),
          ),
          title: Text(
            LocaleKeys.logout2.tr(),
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Text(
            LocaleKeys.logoutDescriptionQuestion.tr(),
            style: TextStyle(
              fontSize: 14.sp,
              color: AppColors.textSecondary,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                LocaleKeys.cancel.tr(),
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.of(context).pop();
                
                // Logout API çağrısı yap
                final authService = AuthService();
                await authService.logout();
                
                // Local storage'ı temizle
                await Config.storage.deleteAll();

                if (context.mounted) {
                  context.go('/login');
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
              child: Text(
                LocaleKeys.logout2.tr(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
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
        color: theme.theme.cardColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: theme.theme.shadowColor.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16.r),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                Container(
                  width: 48.w,
                  height: 48.w,
                  decoration: BoxDecoration(
                    color: theme.theme.scaffoldBackgroundColor,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Center(child: icon),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: theme.theme.textTheme.displayLarge?.color,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                if (showArrow)
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 16.r,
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
    return InkWell(
      borderRadius: BorderRadius.circular(12.r),
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Row(
          children: [
            Container(
              width: 24.w,
              height: 24.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? AppColors.primary : AppColors.grey200,
              ),
              child: Center(
                child: Icon(
                  isSelected ? Icons.check_circle_rounded : Icons.circle_rounded,
                  size: 16.r,
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                ),
              ),
            ),
            SizedBox(width: 12.w),
            Text(
              title,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
