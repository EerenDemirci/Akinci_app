import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/gen/easy_localization_generator.dart';
import 'package:synclist/src/config/svg/svgs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class ListOptionsSheet extends StatefulWidget {
  final Function(bool) onShowPrices;
  final Function() onShowHistory;
  final Function() onSort;
  final bool showPrices;

  const ListOptionsSheet({
    super.key,
    required this.onShowPrices,
    required this.onShowHistory,
    required this.onSort,
    this.showPrices = false,
  });

  @override
  State<ListOptionsSheet> createState() => _ListOptionsSheetState();
}

class _ListOptionsSheetState extends State<ListOptionsSheet> {
  late bool _showPrices;

  @override
  void initState() {
    super.initState();
    _showPrices = widget.showPrices;
  }

  @override
  Widget build(BuildContext context) {
    final theme = AdaptiveTheme.of(context);

    return Container(
      margin: EdgeInsets.only(bottom: MediaQuery.of(context).viewPadding.bottom),
      decoration: BoxDecoration(
        color: theme.theme.colorScheme.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.r),
          topRight: Radius.circular(16.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            width: 40.w,
            height: 4.h,
            margin: EdgeInsets.only(top: 1.h, bottom: 12.h),
            decoration: BoxDecoration(
              color: theme.theme.dividerColor,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),

          // Header
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocaleKeys.listOptions.tr(),
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w600,
                    color: theme.theme.textTheme.displayLarge?.color,
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    LocaleKeys.okey.tr(),
                    style: TextStyle(
                      color: theme.theme.colorScheme.primary,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Options
          _buildOption(
            context: context,
            icon: AssetSvg.seeprice.svg(),
            label: LocaleKeys.showPrices.tr(),
            trailing: Switch.adaptive(
              value: _showPrices,
              onChanged: (value) {
                setState(() {
                  _showPrices = value;
                });
                widget.onShowPrices(value);
              },
            ),
            onTap: () {
              setState(() {
                _showPrices = !_showPrices;
              });
              widget.onShowPrices(_showPrices);
            },
          ),
          Divider(height: 0.h, color: theme.theme.dividerColor),
          _buildOption(
            context: context,
            icon: AssetSvg.listhistory.svg(),
            label: LocaleKeys.listHistory.tr(),
            onTap: () {
              context.push("/transaction-history");
            },
          ),
          Divider(height: 0.h, color: theme.theme.dividerColor),

          _buildOption(
            context: context,
            icon: AssetSvg.sort.svg(),
            label: LocaleKeys.sort.tr(),
            trailing: Row(
              children: [
                Text(
                  LocaleKeys.sortByAddTime.tr(),
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w500,
                    color: theme.theme.textTheme.displayMedium?.color,
                  ),
                ),
                SizedBox(width: 4.w),
                Icon(
                  Icons.keyboard_arrow_down,
                  size: 20.r,
                  color: theme.theme.textTheme.displayMedium?.color,
                ),
              ],
            ),
            onTap: () {
              Navigator.pop(context);
              widget.onSort();
            },
          ),
          SizedBox(height: 24.h),
        ],
      ),
    );
  }

  Widget _buildOption({
    required BuildContext context,
    required SvgPicture icon,
    required String label,
    required VoidCallback onTap,
    Widget? trailing,
  }) {
    final theme = AdaptiveTheme.of(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
        child: Row(
          children: [
            icon,
            SizedBox(width: 16.w),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: theme.theme.textTheme.displayLarge?.color,
                ),
              ),
            ),
            if (trailing != null) trailing,
          ],
        ),
      ),
    );
  }
}
