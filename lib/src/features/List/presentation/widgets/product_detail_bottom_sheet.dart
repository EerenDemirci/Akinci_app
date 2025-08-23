import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/constant/custom_toast_notification.dart';
import 'package:toastification/toastification.dart';
import '../../data/models/product_model.dart';
import '../../domain/repositories/list_repository.dart';

import '../../../../config/svg/svgs.dart';
import 'product_image_widget.dart';
import 'quantity_input_widget.dart';
import 'unit_selector_widget.dart';
import 'price_input_widget.dart';
import '../../../../core/graphql/scheme.graphql.dart';

class ProductDetailBottomSheet extends StatefulWidget {
  final String title;
  final String quantity;
  final String unit;
  final double? price;
  final Function(String quantity, String unit, bool isCompleted, double? price) onComplete;
  final VoidCallback onDelete;
  final SelectedProduct product;
  final Function(String? imageUrl)? onImageChanged;
  final String listId;
  final String workspaceId;
  final String listItemId;
  final String itemId;
  final bool isCompleted;

  const ProductDetailBottomSheet({
    super.key,
    required this.title,
    required this.quantity,
    required this.unit,
    required this.onComplete,
    required this.onDelete,
    required this.product,
    this.onImageChanged,
    this.price,
    required this.listId,
    required this.workspaceId,
    required this.listItemId,
    required this.itemId,
    required this.isCompleted,
  });

  @override
  State<ProductDetailBottomSheet> createState() => _ProductDetailBottomSheetState();
}

class _ProductDetailBottomSheetState extends State<ProductDetailBottomSheet> {
  late String quantity;
  late String selectedUnit;
  late TextEditingController _quantityController;
  late TextEditingController _priceController;
  late SelectedProduct _product;
  final List<Enum_QuantityType> units = [
    Enum_QuantityType.Adet,
    Enum_QuantityType.Gram,
    Enum_QuantityType.Kilogram,
    Enum_QuantityType.Litre,
    Enum_QuantityType.Paket,
  ];

  // Helper method to convert enum to display name
  String _getUnitDisplayName(Enum_QuantityType quantityType) {
    switch (quantityType) {
      case Enum_QuantityType.Adet:
        return 'adet';
      case Enum_QuantityType.Gram:
        return 'gr';
      case Enum_QuantityType.Kilogram:
        return 'kg';
      case Enum_QuantityType.Litre:
        return 'lt';
      case Enum_QuantityType.Paket:
        return 'paket';
      case Enum_QuantityType.$unknown:
        return 'adet';
    }
  }

  // Helper method to convert display name to enum
  Enum_QuantityType _getEnumFromDisplayName(String displayName) {
    switch (displayName) {
      case 'adet':
        return Enum_QuantityType.Adet;
      case 'gr':
      case 'gram':
        return Enum_QuantityType.Gram;
      case 'kg':
      case 'kilogram':
        return Enum_QuantityType.Kilogram;
      case 'lt':
      case 'litre':
        return Enum_QuantityType.Litre;
      case 'paket':
        return Enum_QuantityType.Paket;
      default:
        return Enum_QuantityType.Adet;
    }
  }

  @override
  void initState() {
    super.initState();
    quantity = widget.quantity;
    selectedUnit = widget.unit;
    _product = widget.product;
    _quantityController = TextEditingController(text: quantity);
    _priceController = TextEditingController(text: widget.price?.toStringAsFixed(2).replaceAll('.', ',') ?? '0,00');
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _updateQuantity(String value) {
    setState(() {
      quantity = value;
    });
  }

  void _handleUnitChange(String? newValue) {
    if (newValue != null) {
      setState(() {
        final oldUnit = selectedUnit;
        selectedUnit = newValue;

        // Reset quantity based on unit change
        if (oldUnit != 'adet' && newValue == 'adet') {
          // Switching to adet from any other unit
          quantity = '1';
          _quantityController.text = '1';
        } else if (oldUnit == 'adet' && newValue != 'adet') {
          // Switching from adet to any other unit
          quantity = '0';
          _quantityController.text = '0';
        }
      });
    }
  }

  double? _parsePrice(String price) {
    try {
      return double.parse(price.replaceAll(',', '.'));
    } catch (e) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    return GestureDetector(
      onTap: () {
        // Klavyeyi kapat
        FocusScope.of(context).unfocus();
      },
      child: Container(
        padding: EdgeInsets.only(
          left: 16.w,
          right: 16.w,
          top: 16.h,
          bottom: MediaQuery.of(context).viewInsets.bottom + 46.h,
        ),
        decoration: BoxDecoration(
          color: theme.theme.bottomSheetTheme.backgroundColor,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16.r),
            topRight: Radius.circular(16.r),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      LocaleKeys.productDetails.tr(),
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.theme.textTheme.displayLarge?.color,
                      ),
                    ),
                  ),
                  Flexible(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () async {
                              try {
                                final quantityType = _getEnumFromDisplayName(selectedUnit);
                                final parsedQuantity = double.tryParse(quantity) ?? 1.0;
                                final parsedPrice = _parsePrice(_priceController.text) ?? 0.0;
                                final iconToUse = _product.imageUrl ?? '';

                                if (kDebugMode) {
                                  print('🔄 Updating item details:');
                                }
                                if (kDebugMode) {
                                  print('   📋 List ID: ${widget.listId}');
                                }
                                if (kDebugMode) {
                                  print('   🆔 Item ID: ${widget.itemId}');
                                }
                                if (kDebugMode) {
                                  print('   🏢 Workspace ID: ${widget.workspaceId}');
                                }
                                if (kDebugMode) {
                                  print('   📝 Name: ${widget.title}');
                                }
                                if (kDebugMode) {
                                  print('   🔢 List Item ID: ${widget.listItemId}');
                                }
                                if (kDebugMode) {
                                  print('   🔢 Quantity: $parsedQuantity');
                                }
                                if (kDebugMode) {
                                  print('   📏 Quantity Type: $quantityType');
                                }
                                if (kDebugMode) {
                                  print('   💰 Unit Price: $parsedPrice');
                                }
                                if (kDebugMode) {
                                  print('   🖼️ Icon: $iconToUse');
                                }

                                // Additional safety checks
                                if (widget.itemId.isEmpty) {
                                  if (kDebugMode) {
                                    print('⚠️ WARNING: Item ID is empty!');
                                  }
                                  throw Exception('Item ID cannot be empty');
                                }
                                if (widget.listId.isEmpty) {
                                  if (kDebugMode) {
                                    print('⚠️ WARNING: List ID is empty!');
                                  }
                                  throw Exception('List ID cannot be empty');
                                }
                                if (widget.workspaceId.isEmpty) {
                                  if (kDebugMode) {
                                    print('⚠️ WARNING: Workspace ID is empty!');
                                  }
                                  throw Exception('Workspace ID cannot be empty');
                                }
                                if (widget.listItemId.isEmpty) {
                                  if (kDebugMode) {
                                    print('⚠️ WARNING: List Item ID is empty!');
                                  }
                                  throw Exception('List Item ID cannot be empty');
                                }

                                final result = await ListRepository().updateItemDetails(
                                  widget.listId,
                                  widget.itemId,
                                  widget.workspaceId,
                                  widget.title,
                                  widget.listItemId,
                                  parsedQuantity,
                                  quantityType,
                                  parsedPrice,
                                  Input_ListItemAttachmentInput(
                                    image: iconToUse,
                                    description: widget.title,
                                  ),
                                );

                                if (result?.hasException == true) {
                                  if (kDebugMode) {
                                    print('❌ Update failed with exception: ${result?.exception}');
                                  }
                                  throw Exception('API returned error: ${result?.exception}');
                                }

                                if (kDebugMode) {
                                  print('✅ Update successful');
                                }

                                // Update the image in parent widget if changed
                                if (widget.onImageChanged != null) {
                                  widget.onImageChanged!(_product.imageUrl);
                                }

                                // Call the original onComplete callback
                                widget.onComplete(
                                  quantity,
                                  selectedUnit,
                                  widget.isCompleted,
                                  _parsePrice(_priceController.text),
                                );

                                // Close the bottom sheet
                                // ignore: use_build_context_synchronously
                                Navigator.pop(context);
                              } catch (e) {
                                if (kDebugMode) {
                                  print('💥 Update item details error: $e');
                                }
                                // Handle error - show snackbar or toast
                                if (context.mounted) {
                                  customToastNotification(
                                      context, '${LocaleKeys.productUpdateError.tr()}: $e', ToastificationType.error);
                                }
                              }
                            },
                            style: OutlinedButton.styleFrom(
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
                              side: BorderSide(
                                color: theme.theme.colorScheme.primary,
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                            child: Text(
                              LocaleKeys.edit.tr(),
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w600,
                                color: theme.theme.colorScheme.primary,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () async {
                              try {
                                final quantityType = _getEnumFromDisplayName(selectedUnit);
                                final parsedQuantity = double.tryParse(quantity) ?? 1.0;
                                final parsedPrice = _parsePrice(_priceController.text) ?? 0.0;
                                final iconToUse = _product.imageUrl ?? '';

                                if (kDebugMode) {
                                  print('✅ Marking item as completed and updating:');
                                }
                                if (kDebugMode) {
                                  print('   📋 List ID: ${widget.listId}');
                                }
                                if (kDebugMode) {
                                  print('   🆔 Item ID: ${widget.itemId}');
                                }
                                if (kDebugMode) {
                                  print('   💰 Unit Price: $parsedPrice');
                                }
                                if (kDebugMode) {
                                  print('   🖼️ Icon: $iconToUse');
                                }

                                // Additional safety checks
                                if (widget.itemId.isEmpty) {
                                  if (kDebugMode) {
                                    print('⚠️ WARNING: Item ID is empty!');
                                  }
                                  throw Exception('Item ID cannot be empty');
                                }

                                final result = await ListRepository().updateItemDetails(
                                  widget.listId,
                                  widget.itemId,
                                  widget.workspaceId,
                                  widget.title,
                                  widget.listItemId,
                                  parsedQuantity,
                                  quantityType,
                                  parsedPrice,
                                  Input_ListItemAttachmentInput(
                                    image: iconToUse,
                                    description: widget.title,
                                  ),
                                );

                                if (result?.hasException == true) {
                                  if (kDebugMode) {
                                    print('❌ Update failed: ${result?.exception}');
                                  }
                                  throw Exception('API error: ${result?.exception}');
                                }

                                // Update the image in parent widget if changed
                                if (widget.onImageChanged != null) {
                                  widget.onImageChanged!(_product.imageUrl);
                                }

                                widget.onComplete(
                                  quantity,
                                  selectedUnit,
                                  true,
                                  _parsePrice(_priceController.text),
                                );

                                // Close only the bottom sheet
                                // ignore: use_build_context_synchronously
                                Navigator.pop(context);
                              } catch (e) {
                                if (kDebugMode) {
                                  print('💥 Mark as completed error: $e');
                                }
                                if (context.mounted) {
                                  customToastNotification(
                                      context, '${LocaleKeys.productUpdateError.tr()}: $e', ToastificationType.error);
                                }
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
                              backgroundColor: Colors.green,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.check_circle_outline,
                                  size: 14.r,
                                  color: Colors.white,
                                ),
                                SizedBox(width: 3.w),
                                Text(
                                  LocaleKeys.receipt.tr(),
                                  style: TextStyle(
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  ProductImageWidget(
                    product: _product,
                    onImageChanged: widget.onImageChanged != null
                        ? (String? imageUrl) {
                            setState(() {
                              _product = _product.copyWith(imageUrl: imageUrl);
                            });
                            // Don't call parent callback here - only update when "Düzelt" is pressed
                          }
                        : null,
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.title,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w500,
                                color: theme.theme.textTheme.displayLarge?.color,
                              ),
                            ),
                            Text(
                              widget.product.attachment?.description ?? "",
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: theme.theme.textTheme.bodyMedium?.color,
                              ),
                            ),
                          ],
                        ),
                        if (widget.price != null) ...[
                          SizedBox(height: 4.h),
                          Text(
                            '${widget.price!.toStringAsFixed(2)}₺',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: theme.theme.colorScheme.primary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: QuantityInputWidget(
                      quantity: quantity,
                      selectedUnit: selectedUnit,
                      controller: _quantityController,
                      onQuantityChanged: _updateQuantity,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  UnitSelectorWidget(
                    selectedUnit: selectedUnit,
                    units: units,
                    onUnitChanged: _handleUnitChange,
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              PriceInputWidget(controller: _priceController),
              SizedBox(height: 16.h),
              InkWell(
                onTap: widget.onDelete,
                child: Row(
                  children: [
                    AssetSvg.deleted.svg(),
                    SizedBox(width: 8.w),
                    Text(
                      LocaleKeys.deleteProduct.tr(),
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: theme.theme.colorScheme.error,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
