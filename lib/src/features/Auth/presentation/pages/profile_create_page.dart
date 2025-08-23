import 'dart:io';
import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:toastification/toastification.dart';
import '../../../../constant/custom_toast_notification.dart';
import '../../../../widgets/app_text_field.dart';
import '../../../../constant/app_dimensions.dart';
import '../../../../constant/image_picker_utils.dart';
import '../../../../config/theme/colors.dart';

class ProfileCreatePage extends StatefulWidget {
  const ProfileCreatePage({super.key});

  @override
  State<ProfileCreatePage> createState() => _ProfileCreatePageState();
}

class _ProfileCreatePageState extends State<ProfileCreatePage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;

  File? _profileImage;

  @override
  void initState() {
    super.initState();
  }

  Future<void> _pickProfileImage() async {
    try {
      final File? image = await ImagePickerUtils.showImagePickerDialog(
        context,
        maxWidth: 800,
        maxHeight: 800,
        imageQuality: 85,
        title: "Profil Fotoğrafını Değiştir",
        cameraText: "Kamera ile Çek",
        galleryText: "Galeriden Seç",
        cancelText: "İptal",
      );

      if (image != null) {
        setState(() {
          _profileImage = image;
        });
      }
    } catch (e) {
      customToastNotification(
          context, 'Fotoğraf seçilirken bir hata oluştu: ${e.toString()}', ToastificationType.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profil Oluştur',
          style: TextStyle(
            color: theme.theme.colorScheme.onSurface,
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppDimensions.paddingL),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildProfileHeader(theme),
              SizedBox(height: AppDimensions.spacingXL),
              AppTextField(
                borderColor: theme.theme.colorScheme.primary,
                controller: _nameController,
                label: LocaleKeys.name.tr(),
                hint: LocaleKeys.nameDescription.tr(),
                keyboardType: TextInputType.name,
                prefix: const Icon(Icons.person_outline),
              ),
              SizedBox(height: AppDimensions.spacingXL),
              AppButton(
                borderRadius: BorderRadius.circular(999.r),
                text: LocaleKeys.save.tr(),
                isLoading: false,
                isFullWidth: true,
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(
          left: AppDimensions.paddingL,
          right: AppDimensions.paddingL,
          bottom: MediaQuery.of(context).padding.bottom + AppDimensions.paddingM,
          top: AppDimensions.paddingM,
        ),
        child: _buildTermsAndPrivacyText(theme),
      ),
    );
  }

  Widget _buildProfileHeader(AdaptiveThemeManager<ThemeData> theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: theme.theme.colorScheme.primary,
                  width: 3,
                ),
              ),
              child: CircleAvatar(
                radius: 60,
                backgroundColor: theme.theme.inputDecorationTheme.fillColor,
                backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null,
                child: _profileImage == null
                    ? Icon(
                        Icons.person,
                        size: 60,
                        color: theme.theme.colorScheme.primary,
                      )
                    : null,
              ),
            ),
            Container(
              padding: EdgeInsets.all(AppDimensions.paddingXXXS),
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(
                  Icons.camera_alt,
                  color: Colors.white,
                ),
                onPressed: _pickProfileImage,
              ),
            ),
          ],
        ),
        SizedBox(height: AppDimensions.spacingM),
      ],
    );
  }

  Widget _buildTermsAndPrivacyText(AdaptiveThemeManager<ThemeData> theme) {
    final currentLocale = context.locale.languageCode;
    final isTurkish = currentLocale == 'tr';

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppDimensions.paddingM),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            // ignore: deprecated_member_use
            color: theme.theme.colorScheme.onSurface.withOpacity(0.7),
            height: 1.4,
          ),
          children: [
            TextSpan(
              text: isTurkish ? "Devam ederek " : "By continuing, you agree to our ",
            ),
            TextSpan(
              text: isTurkish ? "Kullanım Şartları ve Gizlilik Politikası" : "Terms of Service and Privacy Policy",
              style: TextStyle(
                color: theme.theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
              ),
            ),
            TextSpan(
              text: isTurkish ? "nı kabul etmiş olursunuz." : ".",
            ),
          ],
        ),
      ),
    );
  }
}
