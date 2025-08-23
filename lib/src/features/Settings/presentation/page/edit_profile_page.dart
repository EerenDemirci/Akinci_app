import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'dart:io';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:synclist/src/core/graphql/scheme.graphql.dart';
import 'package:synclist/src/features/Settings/data/repository/settings_repository.dart';
import 'package:synclist/src/features/Settings/presentation/Blocs/bloc/get_user_bloc.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:synclist/src/core/utils/utils.dart';
import 'package:toastification/toastification.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();
  bool _isLoading = false;
  bool _isUploadingImage = false;
  String? _uploadedImageUrl;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 80,
      );

      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
        });

        // Upload image immediately after selection
        await _uploadImage(File(image.path));
      }
    } catch (e) {
      if (mounted) {
        customToastNotification(context, 'Fotoğraf seçilirken hata oluştu: $e', ToastificationType.error);
      }
    }
  }

  Future<void> _uploadImage(File imageFile) async {
    setState(() {
      _isUploadingImage = true;
    });

    try {
      final accessToken = await Config.storage.read(key: 'access_token');

      if (accessToken != null) {
        // Dosyayı upload et
        final uploadResponse = await Utils().uploadFile(imageFile, accessToken);

        // Upload başarılı ise URL ile güncelle
        if (uploadResponse != null && uploadResponse['fileLink'] != null) {
          final fileLink = uploadResponse['fileLink'] as String;
          // Full URL oluştur (Config.fileUrl + fileLink)
          final imageUrl = fileLink;

          setState(() {
            _uploadedImageUrl = imageUrl;
          });

          debugPrint('Image uploaded successfully: $imageUrl');

          if (mounted) {
            customToastNotification(context, 'Fotoğraf başarıyla yüklendi!', ToastificationType.success);
          }
        } else {
          debugPrint('Upload response is invalid: $uploadResponse');
          throw Exception('Upload response is invalid');
        }
      } else {
        debugPrint('Access token is null');
        throw Exception('Access token is null');
      }
    } catch (uploadError) {
      debugPrint('Error uploading image: $uploadError');

      if (mounted) {
        customToastNotification(context, 'Fotoğraf yüklenirken hata oluştu: $uploadError', ToastificationType.error);
      }

      // Upload başarısız olursa selected image'i temizle
      setState(() {
        _selectedImage = null;
        _uploadedImageUrl = null;
      });
    } finally {
      if (mounted) {
        setState(() {
          _isUploadingImage = false;
        });
      }
    }
  }

  Future<void> _showImageSourceDialog() async {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        final theme = AdaptiveTheme.of(context);
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          title: Text(
            'Fotoğraf Seç',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(
                  Icons.photo_library_outlined,
                  color: AppColors.primary,
                  size: 24.r,
                ),
                title: Text(
                  'Galeriden Seç',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  _pickImage();
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.camera_alt_outlined,
                  color: AppColors.primary,
                  size: 24.r,
                ),
                title: Text(
                  'Kamera ile Çek',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onTap: () async {
                  Navigator.of(context).pop();
                  try {
                    final XFile? image = await _picker.pickImage(
                      source: ImageSource.camera,
                      maxWidth: 512,
                      maxHeight: 512,
                      imageQuality: 80,
                    );

                    if (image != null) {
                      setState(() {
                        _selectedImage = File(image.path);
                      });

                      // Upload image immediately after capture
                      await _uploadImage(File(image.path));
                    }
                  } catch (e) {
                    if (mounted) {
                      customToastNotification(context, 'Fotoğraf çekilemedi: $e', ToastificationType.error);
                    }
                  }
                },
              ),
              if (_selectedImage != null)
                ListTile(
                  leading: Icon(
                    Icons.delete_outline,
                    color: AppColors.error,
                    size: 24.r,
                  ),
                  title: Text(
                    'Fotoğrafı Kaldır',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: AppColors.error,
                    ),
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                    setState(() {
                      _selectedImage = null;
                      _uploadedImageUrl = null;
                    });
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _saveProfile() async {
    // Form validation kontrolü - eğer geçerli değilse çık
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    try {
      // Profil güncelleme API çağrısı
      final result = await SettingsRepository().updateProfile(
        true,
        Input_updateProfileDto(
          firstname: _firstNameController.text.trim(),
          lastname: _lastNameController.text.trim(),
          avatar: _uploadedImageUrl,
        ),
      );

      if (mounted) {
        if (result?.hasException ?? false) {
          // Hata durumu
          final errorMessage = result?.exception?.graphqlErrors.first.message ??
              result?.exception?.toString() ??
              'Profil güncellenirken hata oluştu';

          customToastNotification(context, errorMessage, ToastificationType.error);
        } else {
          // Başarılı durum
          customToastNotification(context, 'Profil başarıyla güncellendi!', ToastificationType.success);

          // User data'yı yenile
          context.read<GetUserBloc>().add(const GetUserEvent.getUser());

          // Sayfayı kapat
          context.pop();
        }
      }
    } catch (e) {
      if (mounted) {
        debugPrint('Error updating profile: $e');
        customToastNotification(context, 'Beklenmeyen bir hata oluştu: $e', ToastificationType.error);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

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
          LocaleKeys.editProfile.tr(),
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: theme.theme.textTheme.displayLarge?.color,
          ),
        ),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: theme.theme.textTheme.displayLarge?.color,
            size: 20.r,
          ),
        ),
      ),
      body: BlocBuilder<GetUserBloc, GetUserState>(
        builder: (context, state) {
          return state.maybeWhen(
            orElse: () => const Center(child: CircularProgressIndicator()),
            loaded: (user) {
              // Initialize controllers with current user data
              if (_firstNameController.text.isEmpty) {
                _firstNameController.text = user.firstname ?? '';
                _lastNameController.text = user.lastname ?? '';
                _emailController.text = user.email ?? '';
              }

              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // Avatar Section
                      _AvatarSection(
                        user: user,
                        selectedImage: _selectedImage,
                        uploadedImageUrl: _uploadedImageUrl != null
                            ? Config.fileUrl + _uploadedImageUrl!
                            : Config.fileUrl + user.avatar!,
                        isUploading: _isUploadingImage,
                        onTap: _showImageSourceDialog,
                        theme: theme,
                      ),
                      SizedBox(height: 32.h),

                      // Form Fields
                      _FormSection(
                        firstNameController: _firstNameController,
                        lastNameController: _lastNameController,
                        emailController: _emailController,
                        theme: theme,
                      ),
                      SizedBox(height: 40.h),

                      // Save Button
                      _SaveButton(
                        onPressed: _saveProfile,
                        isLoading: _isLoading,
                        theme: theme,
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _AvatarSection extends StatelessWidget {
  final dynamic user;
  final File? selectedImage;
  final String? uploadedImageUrl;
  final bool isUploading;
  final VoidCallback onTap;
  final AdaptiveThemeManager<ThemeData> theme;

  const _AvatarSection({
    required this.user,
    required this.selectedImage,
    required this.uploadedImageUrl,
    required this.isUploading,
    required this.onTap,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          LocaleKeys.profilePhoto.tr(),
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: theme.theme.textTheme.displayLarge?.color,
          ),
        ),
        SizedBox(height: 16.h),
        GestureDetector(
          onTap: isUploading ? null : onTap,
          child: Stack(
            children: [
              Container(
                width: 120.w,
                height: 120.w,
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
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(60.r),
                  child: _buildAvatarContent(),
                ),
              ),
              // Upload loading overlay
              if (isUploading)
                Container(
                  width: 120.w,
                  height: 120.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withOpacity(0.5),
                  ),
                  child: Center(
                    child: SizedBox(
                      width: 30.w,
                      height: 30.w,
                      child: const CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        strokeWidth: 3,
                      ),
                    ),
                  ),
                ),
              Positioned(
                bottom: 0,
                right: 8.w,
                child: Container(
                  width: 36.w,
                  height: 36.w,
                  decoration: BoxDecoration(
                    color: isUploading ? AppColors.grey400 : AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: theme.theme.scaffoldBackgroundColor,
                      width: 3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    isUploading ? Icons.hourglass_empty_rounded : Icons.camera_alt_rounded,
                    color: Colors.white,
                    size: 18.r,
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          isUploading ? LocaleKeys.photoUploading.tr() : LocaleKeys.changePhoto.tr(),
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            color: isUploading ? AppColors.primary : AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildAvatarContent() {
    // Önce upload edilmiş URL'yi kontrol et
    if (uploadedImageUrl != null) {
      return Image.network(
        uploadedImageUrl!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _buildInitials(),
      );
    }

    // Sonra seçilmiş local image'i kontrol et
    if (selectedImage != null) {
      return Image.file(
        selectedImage!,
        fit: BoxFit.cover,
      );
    }

    // Son olarak kullanıcının mevcut avatarını kontrol et
    if (user.avatar != null && user.avatar!.isNotEmpty) {
      return Image.network(
        Config.fileUrl + user.avatar!,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => _buildInitials(),
      );
    }

    return _buildInitials();
  }

  Widget _buildInitials() {
    final firstName = user.firstname ?? '';
    final lastName = user.lastname ?? '';

    String initials = '';
    if (firstName.isNotEmpty) initials += firstName[0];
    if (lastName.isNotEmpty) initials += lastName[0];

    return Center(
      child: Text(
        initials.toUpperCase(),
        style: TextStyle(
          fontSize: 40.sp,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _FormSection extends StatelessWidget {
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final AdaptiveThemeManager<ThemeData> theme;

  const _FormSection({
    required this.firstNameController,
    required this.lastNameController,
    required this.emailController,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocaleKeys.personalInformation.tr(),
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: theme.theme.textTheme.displayLarge?.color,
          ),
        ),
        SizedBox(height: 20.h),

        // First Name
        _CustomTextField(
          controller: firstNameController,
          label: LocaleKeys.firstName.tr(),
          hint: LocaleKeys.firstNameHint.tr(),
          icon: Icons.person_outline_rounded,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return LocaleKeys.firstNameRequired.tr();
            }
            if (value.trim().length < 2) {
              return LocaleKeys.firstNameMinLength.tr();
            }
            return null;
          },
          theme: theme,
        ),
        SizedBox(height: 16.h),

        // Last Name
        _CustomTextField(
          controller: lastNameController,
          label: LocaleKeys.lastName.tr(),
          hint: LocaleKeys.lastNameHint.tr(),
          icon: Icons.person_outline_rounded,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return LocaleKeys.lastNameRequired.tr();
            }
            if (value.trim().length < 2) {
              return LocaleKeys.lastNameMinLength.tr();
            }
            return null;
          },
          theme: theme,
        ),
        SizedBox(height: 16.h),

        // Email
        _CustomTextField(
          enabled: false,
          controller: emailController,
          label: LocaleKeys.email.tr(),
          hint: LocaleKeys.emailHint.tr(),
          icon: Icons.email_outlined,
          keyboardType: TextInputType.emailAddress,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return LocaleKeys.emailRequired.tr();
            }
            if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value.trim())) {
              return LocaleKeys.emailInvalid.tr();
            }
            return null;
          },
          theme: theme,
        ),
      ],
    );
  }
}

class _CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final AdaptiveThemeManager<ThemeData> theme;
  final bool enabled;

  const _CustomTextField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    required this.theme,
    this.validator,
    this.keyboardType,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: theme.theme.textTheme.displayLarge?.color,
          ),
        ),
        SizedBox(height: 8.h),
        TextFormField(
          enabled: enabled,
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
            color: theme.theme.textTheme.displayLarge?.color,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
              color: AppColors.textTertiary,
            ),
            prefixIcon: Icon(
              icon,
              color: AppColors.primary,
              size: 20.r,
            ),
            filled: true,
            fillColor: theme.theme.cardColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: AppColors.grey200,
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: AppColors.primary,
                width: 2,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: AppColors.error,
                width: 1,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: AppColors.error,
                width: 2,
              ),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
          ),
        ),
      ],
    );
  }
}

class _SaveButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;
  final AdaptiveThemeManager<ThemeData> theme;

  const _SaveButton({
    required this.onPressed,
    required this.isLoading,
    required this.theme,
  });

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
          onTap: isLoading ? null : onPressed,
          child: Center(
            child: isLoading
                ? SizedBox(
                    width: 24.w,
                    height: 24.w,
                    child: const CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      strokeWidth: 2,
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.save_rounded,
                        color: Colors.white,
                        size: 20.r,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        LocaleKeys.saveChanges.tr(),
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
