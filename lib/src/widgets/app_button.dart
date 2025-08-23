import 'package:synclist/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constant/app_dimensions.dart';

enum AppButtonType { primary, secondary, outline, text }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final AppButtonType type;
  final bool isLoading;
  final bool isFullWidth;
  final SvgGenImage? icon;
  final bool iconOnRight;
  final double? width;
  final double? height;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final Color? textColor;
  final TextStyle? textStyle;
  final double? fontSize;
  final FontWeight? fontWeight;
  const AppButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.type = AppButtonType.primary,
    this.isLoading = false,
    this.isFullWidth = false,
    this.icon,
    this.iconOnRight = false,
    this.width,
    this.height,
    this.padding,
    this.borderRadius,
    this.backgroundColor,
    this.textColor,
    this.textStyle,
    this.fontSize,
    this.fontWeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Determine button style based on type
    Color bgColor = backgroundColor ?? _getDefaultBackgroundColor(theme);
    Color txtColor = textColor ?? _getDefaultTextColor(theme);

    // Calculate dimensions
    final buttonBorderRadius = borderRadius ?? BorderRadius.circular(AppDimensions.radiusM);
    final buttonPadding = padding ??
        EdgeInsets.symmetric(
          horizontal: AppDimensions.paddingL,
          vertical: AppDimensions.paddingM,
        );
    final buttonHeight = height ?? AppDimensions.buttonHeightM;

    return SizedBox(
      width: isFullWidth ? double.infinity : width,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: txtColor,
          padding: buttonPadding,
          shape: RoundedRectangleBorder(
            borderRadius: buttonBorderRadius,
            side: type == AppButtonType.outline ? BorderSide(color: theme.primaryColor) : BorderSide.none,
          ),
          elevation: type == AppButtonType.text ? 0 : 2,
        ),
        child: _buildButtonContent(txtColor, theme),
      ),
    );
  }

  Widget _buildButtonContent(Color txtColor, ThemeData theme) {
    if (isLoading) {
      return SizedBox(
        height: 24,
        width: 24,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(txtColor),
        ),
      );
    }

    final buttonText = Text(
      text,
      style: textStyle ??
          TextStyle(
            color: txtColor,
            fontWeight: fontWeight ?? FontWeight.w600,
            fontSize: fontSize ?? 16.sp,
          ),
    );

    if (icon == null) {
      return buttonText;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: iconOnRight
          ? [
              buttonText,
              SizedBox(width: AppDimensions.spacingS),
              icon!.svg(),
            ]
          : [
              icon!.svg(),
              SizedBox(width: AppDimensions.spacingS),
              buttonText,
            ],
    );
  }

  Color _getDefaultBackgroundColor(ThemeData theme) {
    switch (type) {
      case AppButtonType.primary:
        return theme.primaryColor;
      case AppButtonType.secondary:
        return theme.colorScheme.secondary;
      case AppButtonType.outline:
      case AppButtonType.text:
        return Colors.transparent;
    }
  }

  Color _getDefaultTextColor(ThemeData theme) {
    switch (type) {
      case AppButtonType.primary:
      case AppButtonType.secondary:
        return Colors.white;
      case AppButtonType.outline:
      case AppButtonType.text:
        return theme.primaryColor;
    }
  }
}
