import 'package:flutter/material.dart';
import '../constant/app_dimensions.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;
  final double? elevation;
  final Color? shadowColor;
  final Border? border;
  final bool hasShadow;
  final VoidCallback? onTap;
  final bool isSelected;
  final Color? selectedColor;
  final EdgeInsets? margin;
  final Clip clipBehavior;
  final double? width;
  final double? height;

  const AppCard({
    Key? key,
    required this.child,
    this.backgroundColor,
    this.padding,
    this.borderRadius,
    this.elevation,
    this.shadowColor,
    this.border,
    this.hasShadow = true,
    this.onTap,
    this.isSelected = false,
    this.selectedColor,
    this.margin,
    this.clipBehavior = Clip.none,
    this.width,
    this.height,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final cardBorderRadius = borderRadius ?? BorderRadius.circular(AppDimensions.radiusM);

    final cardPadding = padding ?? EdgeInsets.all(AppDimensions.paddingL);

    final cardElevation = hasShadow ? (elevation ?? AppDimensions.elevationS) : 0.0;

    final cardBackgroundColor =
        isSelected ? (selectedColor ?? theme.primaryColor.withOpacity(0.1)) : (backgroundColor ?? theme.cardColor);

    final cardMargin = margin ?? EdgeInsets.zero;

    final cardBorder = border ?? (isSelected ? Border.all(color: theme.primaryColor, width: 2.0) : null);

    final cardWidget = Container(
      width: width,
      height: height,
      margin: cardMargin,
      decoration: BoxDecoration(
        color: cardBackgroundColor,
        borderRadius: cardBorderRadius,
        boxShadow: hasShadow
            ? [
                BoxShadow(
                  color: shadowColor ?? theme.shadowColor.withOpacity(0.1),
                  blurRadius: cardElevation * 4,
                  offset: Offset(0, cardElevation / 2),
                ),
              ]
            : null,
        border: cardBorder,
      ),
      clipBehavior: clipBehavior,
      child: Padding(
        padding: cardPadding,
        child: child,
      ),
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: cardBorderRadius,
        child: cardWidget,
      );
    }

    return cardWidget;
  }
}
