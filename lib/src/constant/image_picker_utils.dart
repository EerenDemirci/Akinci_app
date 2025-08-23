import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Image picking için yardımcı sınıf
class ImagePickerUtils {
  static final ImagePicker _picker = ImagePicker();

  /// Galeriden görsel seçer
  static Future<File?> pickImageFromGallery({
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
    BuildContext? context,
  }) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
        imageQuality: imageQuality ?? 80,
      );

      if (image != null) {
        return File(image.path);
      }
    } catch (e) {
      debugPrint('Galeriden görsel seçme hatası: $e');
    }
    return null;
  }

  /// Kameradan görsel çeker
  static Future<File?> captureImageFromCamera({
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
    BuildContext? context,
  }) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        maxWidth: maxWidth,
        maxHeight: maxHeight,
        imageQuality: imageQuality ?? 80,
      );

      if (image != null) {
        return File(image.path);
      }
    } catch (e) {
      debugPrint('Kameradan görsel çekme hatası: $e');
    }
    return null;
  }

  /// Birden fazla görsel seçer
  static Future<List<File>> pickMultipleImages({
    int? imageQuality,
    BuildContext? context,
  }) async {
    try {
      final List<XFile>? images = await _picker.pickMultiImage(
        imageQuality: imageQuality ?? 80,
      );

      if (images != null && images.isNotEmpty) {
        return images.map((xFile) => File(xFile.path)).toList();
      }
    } catch (e) {
      debugPrint('Çoklu görsel seçme hatası: $e');
    }
    return [];
  }

  /// Video seçer
  static Future<File?> pickVideo({
    ImageSource source = ImageSource.gallery,
    Duration? maxDuration,
    BuildContext? context,
  }) async {
    try {
      final XFile? video = await _picker.pickVideo(
        source: source,
        maxDuration: maxDuration,
      );

      if (video != null) {
        return File(video.path);
      }
    } catch (e) {
      debugPrint('Video seçme hatası: $e');
    }
    return null;
  }

  /// Modern ve estetik image picker bottom sheet gösterir
  static Future<File?> showImagePickerDialog(
    BuildContext context, {
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
    String title = "Fotoğraf Seç",
    String cameraText = "Kamera",
    String galleryText = "Galeri",
    String cancelText = "İptal",
  }) async {
    final ImageSource? source = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (BuildContext context) {
        final theme = Theme.of(context);
        return Container(
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24.r),
              topRight: Radius.circular(24.r),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle bar
                Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: theme.dividerColor.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
                SizedBox(height: 20.h),

                // Title
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: 24.h),

                // Options
                Row(
                  children: [
                    // Camera Option
                    Expanded(
                      child: _buildOptionCard(
                        context: context,
                        icon: Icons.camera_alt_rounded,
                        title: cameraText,
                        subtitle: "Yeni fotoğraf çek",
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(0xFF6366F1), // Indigo
                            const Color(0xFF8B5CF6), // Purple
                          ],
                        ),
                        onTap: () => Navigator.of(context).pop(ImageSource.camera),
                      ),
                    ),
                    SizedBox(width: 16.w),

                    // Gallery Option
                    Expanded(
                      child: _buildOptionCard(
                        context: context,
                        icon: Icons.photo_library_rounded,
                        title: galleryText,
                        subtitle: "Mevcut fotoğraf seç",
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            const Color(0xFF10B981), // Emerald
                            const Color(0xFF059669), // Emerald dark
                          ],
                        ),
                        onTap: () => Navigator.of(context).pop(ImageSource.gallery),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),

                // Cancel Button
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                    child: Text(
                      cancelText,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: theme.colorScheme.onSurface.withOpacity(0.7),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).padding.bottom),
              ],
            ),
          ),
        );
      },
    );

    if (source == null) {
      return null;
    }

    switch (source) {
      case ImageSource.camera:
        return await captureImageFromCamera(
          maxWidth: maxWidth,
          maxHeight: maxHeight,
          imageQuality: imageQuality,
          context: context,
        );
      case ImageSource.gallery:
        return await pickImageFromGallery(
          maxWidth: maxWidth,
          maxHeight: maxHeight,
          imageQuality: imageQuality,
          context: context,
        );
      default:
        return null;
    }
  }

  /// Estetik option card widget'ı
  static Widget _buildOptionCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required Gradient gradient,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: gradient.colors.first.withOpacity(0.3),
              blurRadius: 12,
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
              padding: EdgeInsets.all(20.w),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icon,
                      size: 32.sp,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Resmi kırp
  static Future<File?> cropImage(File imageFile) async {
    try {
      // Burada image_cropper kütüphanesi kullanılabilir
      // Örnek: https://pub.dev/packages/image_cropper

      // Bu örnek için direkt dosyayı döndürüyoruz
      // Gerçek implementasyonda image_cropper eklenerek değiştirilmeli
      return imageFile;
    } catch (e) {
      debugPrint('Resim kırpma hatası: $e');
      return null;
    }
  }

  /// Görsel boyutunu ayarlar
  static Future<File?> resizeImage(
    File imageFile, {
    required int maxWidth,
    required int maxHeight,
  }) async {
    try {
      // Burada flutter_image_compress kütüphanesi kullanılabilir
      // Örnek: https://pub.dev/packages/flutter_image_compress

      // Bu örnek için direkt dosyayı döndürüyoruz
      // Gerçek implementasyonda flutter_image_compress eklenerek değiştirilmeli
      return imageFile;
    } catch (e) {
      debugPrint('Resim boyutlandırma hatası: $e');
      return null;
    }
  }
}
