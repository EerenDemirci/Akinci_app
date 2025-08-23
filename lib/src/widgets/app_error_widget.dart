import 'package:flutter/material.dart';
import '../constant/app_dimensions.dart';

enum ErrorType { general, network, server, unauthorized, notFound }

class AppErrorWidget extends StatelessWidget {
  final String title;
  final String? message;
  final ErrorType type;
  final VoidCallback? onRetry;
  final String? retryLabel;
  final VoidCallback? onAction;
  final String? actionLabel;
  final Color? iconColor;
  final double? iconSize;
  final IconData? customIcon;
  final TextStyle? titleStyle;
  final TextStyle? messageStyle;
  final EdgeInsets? padding;

  const AppErrorWidget({
    Key? key,
    required this.title,
    this.message,
    this.type = ErrorType.general,
    this.onRetry,
    this.retryLabel = 'Retry',
    this.onAction,
    this.actionLabel,
    this.iconColor,
    this.iconSize,
    this.customIcon,
    this.titleStyle,
    this.messageStyle,
    this.padding,
  }) : super(key: key);

  // Factory constructors for common error types
  factory AppErrorWidget.network({
    String title = 'Network Error',
    String? message,
    VoidCallback? onRetry,
    String? retryLabel = 'Retry',
    EdgeInsets? padding,
  }) {
    return AppErrorWidget(
      title: title,
      message: message ?? 'Please check your internet connection and try again',
      type: ErrorType.network,
      onRetry: onRetry,
      retryLabel: retryLabel,
      padding: padding,
    );
  }

  factory AppErrorWidget.server({
    String title = 'Server Error',
    String? message,
    VoidCallback? onRetry,
    String? retryLabel = 'Retry',
    EdgeInsets? padding,
  }) {
    return AppErrorWidget(
      title: title,
      message: message ?? 'Our servers are currently experiencing some issues. Please try again later',
      type: ErrorType.server,
      onRetry: onRetry,
      retryLabel: retryLabel,
      padding: padding,
    );
  }

  factory AppErrorWidget.unauthorized({
    String title = 'Unauthorized',
    String? message,
    VoidCallback? onAction,
    String? actionLabel = 'Login',
    EdgeInsets? padding,
  }) {
    return AppErrorWidget(
      title: title,
      message: message ?? 'You need to be logged in to access this content',
      type: ErrorType.unauthorized,
      onAction: onAction,
      actionLabel: actionLabel,
      padding: padding,
    );
  }

  factory AppErrorWidget.notFound({
    String title = 'Not Found',
    String? message,
    VoidCallback? onAction,
    String? actionLabel = 'Go Back',
    EdgeInsets? padding,
  }) {
    return AppErrorWidget(
      title: title,
      message: message ?? 'The requested resource could not be found',
      type: ErrorType.notFound,
      onAction: onAction,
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
          // Error icon
          Icon(
            customIcon ?? _getIconForErrorType(),
            size: iconSize ?? 80.0,
            color: iconColor ?? theme.colorScheme.error.withOpacity(0.8),
          ),

          SizedBox(height: AppDimensions.spacingL),

          // Title
          Text(
            title,
            style: titleStyle ??
                theme.textTheme.headlineSmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
            textAlign: TextAlign.center,
          ),

          // Optional message
          if (message != null) ...[
            SizedBox(height: AppDimensions.spacingM),
            Text(
              message!,
              style: messageStyle ?? theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],

          SizedBox(height: AppDimensions.spacingXL),

          // Action buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Primary retry button
              if (onRetry != null) ...[
                ElevatedButton(
                  onPressed: onRetry,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primaryColor,
                    foregroundColor: theme.colorScheme.onPrimary,
                  ),
                  child: Text(retryLabel!),
                ),
              ],

              // Optional secondary action button
              if (onAction != null && actionLabel != null) ...[
                if (onRetry != null) SizedBox(width: AppDimensions.spacingM),
                OutlinedButton(
                  onPressed: onAction,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: theme.primaryColor,
                    side: BorderSide(color: theme.primaryColor),
                  ),
                  child: Text(actionLabel!),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  IconData _getIconForErrorType() {
    switch (type) {
      case ErrorType.network:
        return Icons.wifi_off_rounded;
      case ErrorType.server:
        return Icons.cloud_off_rounded;
      case ErrorType.unauthorized:
        return Icons.lock_rounded;
      case ErrorType.notFound:
        return Icons.search_off_rounded;
      case ErrorType.general:
      default:
        return Icons.error_outline_rounded;
    }
  }
}
