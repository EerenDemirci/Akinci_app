import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:synclist/src/core/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../data/models/product_model.dart';

class ProductImageWidget extends StatelessWidget {
  final SelectedProduct product;
  final Function(String? imageUrl)? onImageChanged;

  const ProductImageWidget({
    super.key,
    required this.product,
    this.onImageChanged,
  });

  // Hangi görselin gösterileceğini belirle (öncelik: imageUrl > icon)
  String? get _displayImageUrl {
    if (product.imageUrl != null && product.imageUrl!.isNotEmpty) {
      return product.imageUrl;
    }
    if (product.icon != null && product.icon!.isNotEmpty) {
      return product.icon;
    }
    return null;
  }

  bool get _isNetworkImage {
    final url = _displayImageUrl;
    return url != null;
  }

  bool get _isLocalImage {
    final url = _displayImageUrl;
    return url != null && !url.startsWith('http') && File(url).existsSync();
  }

  void _showImageViewer(BuildContext context) {
    final imageUrl = _displayImageUrl;
    if (imageUrl == null) return;

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) {
          return Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              backgroundColor: Colors.black,
              leading: IconButton(
                icon: const Icon(Icons.close, color: Colors.white),
                onPressed: () => Navigator.of(context).pop(),
              ),
              actions: [
                if (onImageChanged != null)
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.white),
                    onPressed: () {
                      Navigator.of(context).pop();
                      _showImagePickerDialog(context);
                    },
                  ),
              ],
            ),
            body: Center(
              child: InteractiveViewer(
                minScale: 0.5,
                maxScale: 4.0,
                child: Hero(
                  tag: 'product_detail_image_${product.id}',
                  child: _isNetworkImage
                      ? CachedNetworkImage(
                          imageUrl: Config.fileUrl + imageUrl,
                          fit: BoxFit.contain,
                          errorWidget: (context, url, error) => Icon(
                            Icons.image_not_supported_outlined,
                            size: 64.r,
                            color: Colors.grey,
                          ),
                        )
                      : _isLocalImage
                          ? Image.file(
                              File(imageUrl),
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) => Icon(
                                Icons.image_not_supported_outlined,
                                size: 64.r,
                                color: Colors.grey,
                              ),
                            )
                          : Icon(
                              Icons.image_not_supported_outlined,
                              size: 64.r,
                              color: Colors.grey,
                            ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showImagePickerDialog(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(
              Icons.photo_camera_outlined,
              color: theme.theme.colorScheme.primary,
              size: 24.r,
            ),
            SizedBox(width: 8.w),
            Text(LocaleKeys.addImage.tr()),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: Text(LocaleKeys.camera.tr()),
              onTap: () async {
                Navigator.pop(context);
                await _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: Text(LocaleKeys.gallery.tr()),
              onTap: () async {
                Navigator.pop(context);
                await _pickImage(ImageSource.gallery);
              },
            ),
            if (product.imageUrl != null && product.imageUrl!.isNotEmpty)
              ListTile(
                leading: Icon(Icons.restore_outlined, color: theme.theme.colorScheme.primary),
                title: Text(
                  LocaleKeys.returnToDefaultImage.tr(),
                  style: TextStyle(color: theme.theme.colorScheme.primary),
                ),
                onTap: () {
                  Navigator.pop(context);
                  onImageChanged?.call(''); // Clear custom image, fallback to icon
                },
              ),
            if (_displayImageUrl != null)
              ListTile(
                leading: Icon(Icons.delete_outline, color: theme.theme.colorScheme.error),
                title: Text(
                  LocaleKeys.removeImage.tr(),
                  style: TextStyle(color: theme.theme.colorScheme.error),
                ),
                onTap: () {
                  Navigator.pop(context);
                  onImageChanged?.call(null);
                },
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    final ImagePicker imagePicker = ImagePicker();
    try {
      final XFile? image = await imagePicker.pickImage(
        source: source,
        imageQuality: 80,
      );

      if (image != null && onImageChanged != null) {
        // İlk önce local path ile güncelle
        onImageChanged!(image.path);

        try {
          // Access token'ı await ile al
          final accessToken = await Config.storage.read(key: 'access_token');

          if (accessToken != null) {
            // Dosyayı upload et
            final uploadResponse = await Utils().uploadFile(File(image.path), accessToken);

            // Upload başarılı ise URL ile güncelle
            if (uploadResponse != null && uploadResponse['fileLink'] != null) {
              final fileLink = uploadResponse['fileLink'] as String;
              // Full URL oluştur (Config.fileUrl + fileLink)
              final imageUrl = '${Config.fileUrl}$fileLink';
              onImageChanged!(imageUrl);
              debugPrint('Image uploaded successfully: $imageUrl');
            } else {
              debugPrint('Upload response is invalid: $uploadResponse');
            }
          } else {
            debugPrint('Access token is null');
          }
        } catch (uploadError) {
          debugPrint('Error uploading image: $uploadError');
          // Upload başarısız olsa da local path ile devam et
        }
      }
    } catch (e) {
      debugPrint('Error picking image: $e');
    }
  }

  Widget _buildImageContainer(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    final imageUrl = _displayImageUrl;

    if (imageUrl != null) {
      return GestureDetector(
        onTap: () => _showImageViewer(context),
        child: Hero(
          tag: 'product_detail_image_${product.id}',
          child: Container(
            width: 56.w,
            height: 56.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: theme.theme.dividerColor,
                width: 1,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: _isNetworkImage
                  ? CachedNetworkImage(
                      imageUrl: Config.fileUrl + imageUrl,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) => Icon(
                        Icons.image_not_supported_outlined,
                        size: 24.r,
                        color: Colors.grey,
                      ),
                    )
                  : _isLocalImage
                      ? Image.file(
                          File(imageUrl),
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Icon(
                            Icons.image_not_supported_outlined,
                            size: 24.r,
                            color: Colors.grey,
                          ),
                        )
                      : Icon(
                          Icons.image_not_supported_outlined,
                          size: 24.r,
                          color: Colors.grey,
                        ),
            ),
          ),
        ),
      );
    }

    // Görsel yoksa fotoğraf ekleme butonu göster
    return Container(
      width: 56.w,
      height: 56.h,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: IconButton(
        onPressed: onImageChanged != null ? () => _showImagePickerDialog(context) : null,
        icon: Icon(
          Icons.add_photo_alternate_outlined,
          color: Colors.grey[600],
          size: 28.r,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _buildImageContainer(context);
  }
}
