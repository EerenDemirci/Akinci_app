import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:synclist/src/core/utils/utils.dart';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:toastification/toastification.dart';
import 'dart:io';
import '../../data/models/product_model.dart';

class ProductListItem extends StatelessWidget {
  final Product product;
  final VoidCallback onAdd;
  final VoidCallback onRemove;
  final int quantity;
  final String? selectedUnit;
  final Function(String unit, String? customQuantity)? onUnitSelected;
  final Function()? onCancel;
  final Function(String? imageUrl)? onImageChanged;
  final Function(String description)? onDescriptionChanged;
  final String? description;

  const ProductListItem({
    super.key,
    required this.product,
    required this.onAdd,
    required this.onRemove,
    required this.quantity,
    this.selectedUnit,
    this.onUnitSelected,
    this.onCancel,
    this.onImageChanged,
    this.onDescriptionChanged,
    this.description,
  });

  bool get _isWeightBasedUnit => selectedUnit == 'gram' || selectedUnit == 'kilogram' || selectedUnit == 'litre';

  IconData _getUnitIcon(String unit) {
    switch (unit) {
      case 'adet':
        return Icons.format_list_numbered;
      case 'gram':
        return Icons.scale;
      case 'kilogram':
        return Icons.monitor_weight_outlined;
      case 'litre':
        return Icons.water_drop_outlined;
      case 'paket':
        return Icons.inventory_2_outlined;
      default:
        return Icons.straighten;
    }
  }

  // Database'deki enum değerleri ile uyumlu standart birimler
  List<String> _getStandardUnits() {
    return ['adet', 'gram', 'kilogram', 'litre', 'paket'];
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
              leading: Icon(Icons.photo_camera),
              title: Text(LocaleKeys.camera.tr()),
              onTap: () async {
                Navigator.pop(context);
                final ImagePicker imagePicker = ImagePicker();
                try {
                  final XFile? image = await imagePicker.pickImage(
                    source: ImageSource.camera,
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
                          final imageUrl = fileLink;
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
              },
            ),
            ListTile(
              leading: Icon(Icons.photo_library),
              title: Text(LocaleKeys.gallery.tr()),
              onTap: () async {
                Navigator.pop(context);
                final ImagePicker imagePicker = ImagePicker();
                try {
                  final XFile? image = await imagePicker.pickImage(
                    source: ImageSource.gallery,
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
              },
            ),
            if (product.imageUrl != null)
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

  void _showUnitSelector(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    final TextEditingController quantityController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 16.h,
          left: 16.w,
          right: 16.w,
          top: 16.h,
        ),
        decoration: BoxDecoration(
          color: theme.theme.scaffoldBackgroundColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.r),
            topRight: Radius.circular(16.r),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      LocaleKeys.selectUnit.tr(),
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      product.name,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: theme.theme.textTheme.bodySmall?.color,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Container(
                    padding: EdgeInsets.all(4.r),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      // ignore: deprecated_member_use
                      color: theme.theme.dividerColor.withOpacity(0.1),
                    ),
                    child: Icon(
                      Icons.close,
                      size: 20.r,
                      color: theme.theme.iconTheme.color,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 24.h),
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                // ignore: deprecated_member_use
                color: theme.theme.colorScheme.primary.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: theme.theme.colorScheme.primary,
                    size: 20.r,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      LocaleKeys.selectUnitHint.tr(),
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: theme.theme.colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            Wrap(
              spacing: 12.w,
              runSpacing: 12.h,
              children: _getStandardUnits()
                  .map((unit) => InkWell(
                        onTap: () {
                          if (unit == 'gram' || unit == 'kilogram' || unit == 'litre') {
                            showDialog(
                              context: context,
                              builder: (context) => AlertDialog(
                                title: Row(
                                  children: [
                                    Icon(
                                      _getUnitIcon(unit),
                                      color: theme.theme.colorScheme.primary,
                                      size: 24.r,
                                    ),
                                    SizedBox(width: 8.w),
                                    Text(LocaleKeys.enterQuantity.tr()),
                                  ],
                                ),
                                content: TextField(
                                  controller: quantityController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    hintText: LocaleKeys.amount.tr(),
                                    suffixText: unit,
                                    prefixIcon: Icon(_getUnitIcon(unit)),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                      Navigator.pop(context);
                                      onCancel?.call();
                                    },
                                    child: Text(LocaleKeys.cancel.tr()),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      final quantity = quantityController.text.trim();

                                      // Validation
                                      if (quantity.isEmpty) {
                                        customToastNotification(context, 'Miktar boş olamaz', ToastificationType.error);
                                        return;
                                      }

                                      final quantityValue = double.tryParse(quantity);
                                      if (quantityValue == null || quantityValue <= 0) {
                                        customToastNotification(
                                            context, 'Geçerli bir miktar giriniz', ToastificationType.error);
                                        return;
                                      }

                                      Navigator.pop(context);
                                      Navigator.pop(context);
                                      onUnitSelected?.call(unit, quantityController.text);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: theme.theme.colorScheme.primary,
                                    ),
                                    child: Text(LocaleKeys.okey.tr()),
                                  ),
                                ],
                              ),
                            );
                          } else {
                            Navigator.pop(context);
                            onUnitSelected?.call(unit, null);
                          }
                        },
                        child: Container(
                          width: (MediaQuery.of(context).size.width - 48.w) / 2,
                          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                          decoration: BoxDecoration(
                            color: selectedUnit == unit
                                // ignore: deprecated_member_use
                                ? theme.theme.colorScheme.primary.withOpacity(0.1)
                                : theme.theme.cardColor,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color: selectedUnit == unit ? theme.theme.colorScheme.primary : theme.theme.dividerColor,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: EdgeInsets.all(8.r),
                                decoration: BoxDecoration(
                                  color: selectedUnit == unit
                                      // ignore: deprecated_member_use
                                      ? theme.theme.colorScheme.primary.withOpacity(0.1)
                                      // ignore: deprecated_member_use
                                      : theme.theme.dividerColor.withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  _getUnitIcon(unit),
                                  size: 20.r,
                                  color: selectedUnit == unit
                                      ? theme.theme.colorScheme.primary
                                      : theme.theme.iconTheme.color,
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Text(
                                unit,
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w500,
                                  color: selectedUnit == unit
                                      ? theme.theme.colorScheme.primary
                                      : theme.theme.textTheme.bodyLarge?.color,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ))
                  .toList(),
            ),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }

  void _showImageViewer(BuildContext context) {
    AdaptiveTheme.of(context);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) {
          return Scaffold(
            backgroundColor: Colors.black,
            appBar: AppBar(
              backgroundColor: Colors.black,
              leading: IconButton(
                icon: Icon(Icons.close, color: Colors.white),
                onPressed: () => Navigator.of(context).pop(),
              ),
              actions: [
                if (onImageChanged != null)
                  IconButton(
                    icon: Icon(Icons.edit, color: Colors.white),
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
                  tag: 'product_image_${product.id}',
                  child: product.imageUrl != null
                      ? Image.network(
                          '${Config.fileUrl}${product.imageUrl!}',
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) => Icon(
                            Icons.image_not_supported_outlined,
                            size: 64.r,
                            color: Colors.grey,
                          ),
                        )
                      : Image.file(
                          File(product.imageUrl!),
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) => Icon(
                            Icons.image_not_supported_outlined,
                            size: 64.r,
                            color: Colors.grey,
                          ),
                        ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Container(
            padding: EdgeInsets.all(8.w),
            decoration: quantity > 0
                ? BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      // ignore: deprecated_member_use
                      color: theme.theme.colorScheme.primary.withOpacity(0.3),
                      width: 1,
                    ),
                  )
                : null,
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 32.w,
                      height: 32.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.grey[200],
                      ),
                      child: product.icon != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(9999.r),
                              child: CachedNetworkImage(
                                imageUrl: '${Config.fileUrl}${product.icon!}',
                                fit: BoxFit.fill,
                              ),
                            )
                          : Icon(
                              Icons.image_not_supported_outlined,
                              size: 24.r,
                              color: Colors.grey,
                            ),
                    ),
                    SizedBox(width: 16.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name,
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          if (selectedUnit != null && quantity > 0)
                            Text(
                              '$quantity $selectedUnit',
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: theme.theme.textTheme.bodySmall?.color,
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (quantity > 0 && !_isWeightBasedUnit) ...[
                      IconButton(
                        onPressed: onRemove,
                        icon: Container(
                          width: 25.w,
                          height: 25.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            // ignore: deprecated_member_use
                            color: theme.theme.colorScheme.error.withOpacity(0.1),
                          ),
                          child: Icon(
                            Icons.remove,
                            size: 20.sp,
                            color: theme.theme.colorScheme.error,
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        quantity.toString(),
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 8.w),
                    ],
                    if (quantity > 0 && _isWeightBasedUnit)
                      IconButton(
                        onPressed: onCancel,
                        icon: Container(
                          width: 25.w,
                          height: 25.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            // ignore: deprecated_member_use
                            color: theme.theme.colorScheme.error.withOpacity(0.1),
                          ),
                          child: Icon(
                            Icons.close,
                            size: 20.sp,
                            color: theme.theme.colorScheme.error,
                          ),
                        ),
                      ),
                    if (quantity == 0 || !_isWeightBasedUnit)
                      IconButton(
                        onPressed: () {
                          if (quantity == 0) {
                            _showUnitSelector(context);
                          } else if (!_isWeightBasedUnit) {
                            onAdd();
                          }
                        },
                        icon: Container(
                          width: 25.w,
                          height: 25.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            // ignore: deprecated_member_use
                            color: quantity > 0 ? theme.theme.colorScheme.primary.withOpacity(0.1) : Colors.grey[200],
                          ),
                          child: Icon(
                            Icons.add,
                            size: 20.sp,
                            color: quantity > 0 ? theme.theme.colorScheme.primary : Colors.grey[600],
                          ),
                        ),
                      ),
                  ],
                ),
                if (quantity > 0) ...[
                  SizedBox(height: 12.h),
                  Row(
                    children: [
                      if (product.imageUrl != null)
                        GestureDetector(
                          onTap: () => _showImageViewer(context),
                          child: Hero(
                            tag: 'product_image_${product.id}',
                            child: Container(
                              width: 60.w,
                              height: 60.w,
                              margin: EdgeInsets.only(right: 12.w),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(
                                  color: theme.theme.dividerColor,
                                  width: 1,
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8.r),
                                child: product.imageUrl != null
                                    ? Image.network(
                                        '${product.imageUrl!}',
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) => Icon(
                                          Icons.image_not_supported_outlined,
                                          size: 24.r,
                                          color: Colors.grey,
                                        ),
                                      )
                                    : Image.file(
                                        File(product.imageUrl!),
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) => Icon(
                                          Icons.image_not_supported_outlined,
                                          size: 24.r,
                                          color: Colors.grey,
                                        ),
                                      ),
                              ),
                            ),
                          ),
                        ),
                      if (onImageChanged != null)
                        OutlinedButton.icon(
                          onPressed: () => _showImagePickerDialog(context),
                          icon: Icon(
                            product.imageUrl != null ? Icons.edit : Icons.add_photo_alternate_outlined,
                            size: 18.r,
                          ),
                          label: Text(
                            product.imageUrl != null ? LocaleKeys.changeImage.tr() : LocaleKeys.addImage.tr(),
                            style: TextStyle(fontSize: 12.sp),
                          ),
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                          ),
                        ),
                    ],
                  ),
                  if (onDescriptionChanged != null) ...[
                    SizedBox(height: 12.h),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: theme.theme.dividerColor,
                          width: 1,
                        ),
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: LocaleKeys.addDescriptionHint.tr(),
                          prefixIcon: Icon(
                            Icons.description_outlined,
                            size: 20.r,
                            // ignore: deprecated_member_use
                            color: theme.theme.iconTheme.color?.withOpacity(0.6),
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 12.h,
                          ),
                          hintStyle: TextStyle(
                            fontSize: 14.sp,
                            color: theme.theme.textTheme.bodySmall?.color,
                          ),
                        ),
                        style: TextStyle(
                          fontSize: 14.sp,
                        ),
                        maxLines: 2,
                        textInputAction: TextInputAction.done,
                        onChanged: (value) {
                          onDescriptionChanged?.call(value);
                        },
                        controller: TextEditingController(text: description ?? '')
                          ..selection = TextSelection.fromPosition(
                            TextPosition(offset: (description ?? '').length),
                          ),
                      ),
                    ),
                  ],
                ],
              ],
            ),
          ),
        ),
        Divider(
          height: 1,
          indent: 16.w,
          endIndent: 16.w,
          color: theme.theme.dividerColor,
        ),
      ],
    );
  }
}
