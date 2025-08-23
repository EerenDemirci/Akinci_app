import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuantityInputWidget extends StatelessWidget {
  final String quantity;
  final String selectedUnit;
  final TextEditingController controller;
  final Function(String) onQuantityChanged;

  const QuantityInputWidget({
    super.key,
    required this.quantity,
    required this.selectedUnit,
    required this.controller,
    required this.onQuantityChanged,
  });

  Widget _buildQuantityInput(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    if (selectedUnit == 'adet') {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () {
              if (int.parse(quantity) > 1) {
                onQuantityChanged((int.parse(quantity) - 1).toString());
              }
            },
            icon: Icon(
              Icons.remove,
              color: theme.theme.textTheme.displayLarge?.color,
            ),
          ),
          Text(
            quantity,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: theme.theme.textTheme.displayLarge?.color,
            ),
          ),
          IconButton(
            onPressed: () {
              onQuantityChanged((int.parse(quantity) + 1).toString());
            },
            icon: Icon(
              Icons.add,
              color: theme.theme.textTheme.displayLarge?.color,
            ),
          ),
        ],
      );
    } else {
      return TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        onChanged: onQuantityChanged,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: theme.theme.textTheme.displayLarge?.color,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: theme.theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: theme.theme.dividerColor,
        ),
      ),
      child: _buildQuantityInput(context),
    );
  }
}
