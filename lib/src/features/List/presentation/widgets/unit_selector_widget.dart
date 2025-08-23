import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/graphql/scheme.graphql.dart';

class UnitSelectorWidget extends StatelessWidget {
  final String selectedUnit;
  final List<Enum_QuantityType> units;
  final Function(String?) onUnitChanged;

  const UnitSelectorWidget({
    super.key,
    required this.selectedUnit,
    required this.units,
    required this.onUnitChanged,
  });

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
      child: DropdownButton<String>(
        value: selectedUnit,
        underline: const SizedBox(),
        icon: Icon(
          Icons.keyboard_arrow_down,
          color: theme.theme.textTheme.displayLarge?.color,
        ),
        items: units.map((Enum_QuantityType unit) {
          final displayName = _getUnitDisplayName(unit);
          return DropdownMenuItem<String>(
            value: displayName,
            child: Text(
              displayName,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w500,
                color: theme.theme.textTheme.displayLarge?.color,
              ),
            ),
          );
        }).toList(),
        onChanged: onUnitChanged,
      ),
    );
  }
}
