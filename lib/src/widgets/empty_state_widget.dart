import 'package:flutter/material.dart';
import '../constant/app_dimensions.dart';

class EmptyStateWidget extends StatelessWidget {
  final String title;
  final String? message;
  final IconData? icon;
  final Widget? illustration;
  final VoidCallback? onActionPressed;
  final String? actionLabel;
  final Color? iconColor;
  final Color? actionColor;
  final double? iconSize;
  final TextStyle? titleStyle;
  final TextStyle? messageStyle;
  final double verticalSpacing;
  final EdgeInsets? padding;

  const EmptyStateWidget({
    Key? key,
    required this.title,
    this.message,
    this.icon,
    this.illustration,
    this.onActionPressed,
    this.actionLabel,
    this.iconColor,
    this.actionColor,
    this.iconSize,
    this.titleStyle,
    this.messageStyle,
    this.verticalSpacing = 16.0,
    this.padding,
  })  : assert(
          icon != null || illustration != null,
          'Either icon or illustration must be provided',
        ),
        super(key: key);

  // Factory constructors for common empty states
  factory EmptyStateWidget.noResults({
    String title = 'No Results Found',
    String? message,
    VoidCallback? onActionPressed,
    String? actionLabel,
    EdgeInsets? padding,
  }) {
    return EmptyStateWidget(
      title: title,
      message: message ?? 'We couldn\'t find what you\'re looking for',
      icon: Icons.search_off_rounded,
      onActionPressed: onActionPressed,
      actionLabel: actionLabel,
      padding: padding,
    );
  }

  factory EmptyStateWidget.noItems({
    String title = 'No Items',
    String? message,
    VoidCallback? onActionPressed,
    String? actionLabel,
    EdgeInsets? padding,
  }) {
    return EmptyStateWidget(
      title: title,
      message: message ?? 'There are no items to display',
      icon: Icons.inbox_rounded,
      onActionPressed: onActionPressed,
      actionLabel: actionLabel,
      padding: padding,
    );
  }

  factory EmptyStateWidget.noConnection({
    String title = 'No Connection',
    String? message,
    VoidCallback? onActionPressed,
    String? actionLabel = 'Retry',
    EdgeInsets? padding,
  }) {
    return EmptyStateWidget(
      title: title,
      message: message ?? 'Check your internet connection',
      icon: Icons.wifi_off_rounded,
      onActionPressed: onActionPressed,
      actionLabel: actionLabel,
      padding: padding,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final defaultPadding = EdgeInsets.all(AppDimensions.paddingXL);
    final effectivePadding = padding ?? defaultPadding;

    return Padding(
      padding: effectivePadding,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon or illustration
          if (illustration != null)
            illustration!
          else
            Icon(
              icon,
              size: iconSize ?? 80.0,
              color: iconColor ?? theme.colorScheme.secondary.withOpacity(0.7),
            ),

          SizedBox(height: verticalSpacing),

          // Title
          Text(
            title,
            style: titleStyle ?? theme.textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),

          // Optional message
          if (message != null) ...[
            SizedBox(height: verticalSpacing / 2),
            Text(
              message!,
              style: messageStyle ??
                  theme.textTheme.bodyMedium?.copyWith(
                    color: theme.textTheme.bodySmall?.color,
                  ),
              textAlign: TextAlign.center,
            ),
          ],

          // Optional action button
          if (onActionPressed != null && actionLabel != null) ...[
            SizedBox(height: verticalSpacing),
            ElevatedButton(
              onPressed: onActionPressed,
              style: ElevatedButton.styleFrom(
                foregroundColor: theme.colorScheme.onPrimary,
                backgroundColor: actionColor ?? theme.primaryColor,
              ),
              child: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}
