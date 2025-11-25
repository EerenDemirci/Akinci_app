import 'package:flutter/material.dart';
import '../constant/app_dimensions.dart';

enum DialogType { alert, confirm, info, success, error, custom }

class AppDialog extends StatelessWidget {
  final String title;
  final String? message;
  final DialogType type;
  final List<Widget>? actions;
  final VoidCallback? onConfirm;
  final String confirmLabel;
  final VoidCallback? onCancel;
  final String cancelLabel;
  final VoidCallback? onDismiss;
  final Widget? content;
  final bool barrierDismissible;
  final Color? backgroundColor;
  final EdgeInsets? contentPadding;
  final EdgeInsets? actionsPadding;
  final MainAxisAlignment actionsAlignment;
  final IconData? icon;
  final Color? iconColor;
  final double? maxWidth;
  final bool scrollable;

  const AppDialog({
    Key? key,
    required this.title,
    this.message,
    this.type = DialogType.custom,
    this.actions,
    this.onConfirm,
    this.confirmLabel = 'OK',
    this.onCancel,
    this.cancelLabel = 'Cancel',
    this.onDismiss,
    this.content,
    this.barrierDismissible = true,
    this.backgroundColor,
    this.contentPadding,
    this.actionsPadding,
    this.actionsAlignment = MainAxisAlignment.end,
    this.icon,
    this.iconColor,
    this.maxWidth = 400.0,
    this.scrollable = false,
  }) : super(key: key);

  // Static method to show the dialog
  static Future<T?> show<T>({
    required BuildContext context,
    required String title,
    String? message,
    DialogType type = DialogType.custom,
    List<Widget>? actions,
    VoidCallback? onConfirm,
    String confirmLabel = 'OK',
    VoidCallback? onCancel,
    String cancelLabel = 'Cancel',
    VoidCallback? onDismiss,
    Widget? content,
    bool barrierDismissible = true,
    Color? backgroundColor,
    EdgeInsets? contentPadding,
    EdgeInsets? actionsPadding,
    MainAxisAlignment actionsAlignment = MainAxisAlignment.end,
    IconData? icon,
    Color? iconColor,
    double? maxWidth,
    bool scrollable = false,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (BuildContext context) => AppDialog(
        title: title,
        message: message,
        type: type,
        actions: actions,
        onConfirm: onConfirm,
        confirmLabel: confirmLabel,
        onCancel: onCancel,
        cancelLabel: cancelLabel,
        onDismiss: onDismiss,
        content: content,
        barrierDismissible: barrierDismissible,
        backgroundColor: backgroundColor,
        contentPadding: contentPadding,
        actionsPadding: actionsPadding,
        actionsAlignment: actionsAlignment,
        icon: icon,
        iconColor: iconColor,
        maxWidth: maxWidth,
        scrollable: scrollable,
      ),
    );
  }

  // Factory constructors for common dialog types
  static Future<bool?> showConfirm({
    required BuildContext context,
    required String title,
    String? message,
    String confirmLabel = 'Confirm',
    String cancelLabel = 'Cancel',
    VoidCallback? onDismiss,
    Color? backgroundColor,
    IconData? icon,
    Color? iconColor,
    bool barrierDismissible = true,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => AppDialog(
        title: title,
        message: message,
        type: DialogType.confirm,
        confirmLabel: confirmLabel,
        cancelLabel: cancelLabel,
        onDismiss: onDismiss,
        backgroundColor: backgroundColor,
        icon: icon ?? Icons.help_outline_rounded,
        iconColor: iconColor ?? Colors.blue,
        onConfirm: () => Navigator.of(context).pop(true),
        onCancel: () => Navigator.of(context).pop(false),
      ),
    );
  }

  static Future<void> showAlert({
    required BuildContext context,
    required String title,
    String? message,
    String confirmLabel = 'OK',
    VoidCallback? onConfirm,
    VoidCallback? onDismiss,
    Color? backgroundColor,
    IconData? icon,
    bool barrierDismissible = true,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => AppDialog(
        title: title,
        message: message,
        type: DialogType.alert,
        confirmLabel: confirmLabel,
        onDismiss: onDismiss,
        backgroundColor: backgroundColor,
        icon: icon ?? Icons.warning_amber_rounded,
        iconColor: Colors.orange,
        onConfirm: () {
          Navigator.of(context).pop();
          if (onConfirm != null) onConfirm();
        },
      ),
    );
  }

  static Future<void> showSuccess({
    required BuildContext context,
    required String title,
    String? message,
    String confirmLabel = 'OK',
    VoidCallback? onConfirm,
    VoidCallback? onDismiss,
    Color? backgroundColor,
    bool barrierDismissible = true,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => AppDialog(
        title: title,
        message: message,
        type: DialogType.success,
        confirmLabel: confirmLabel,
        onDismiss: onDismiss,
        backgroundColor: backgroundColor,
        icon: Icons.check_circle_outline_rounded,
        iconColor: Colors.green,
        onConfirm: () {
          Navigator.of(context).pop();
          if (onConfirm != null) onConfirm();
        },
      ),
    );
  }

  static Future<void> showError({
    required BuildContext context,
    required String title,
    String? message,
    String confirmLabel = 'OK',
    VoidCallback? onConfirm,
    VoidCallback? onDismiss,
    Color? backgroundColor,
    bool barrierDismissible = true,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => AppDialog(
        title: title,
        message: message,
        type: DialogType.error,
        confirmLabel: confirmLabel,
        onDismiss: onDismiss,
        backgroundColor: backgroundColor,
        icon: Icons.error_outline_rounded,
        iconColor: Colors.red,
        onConfirm: () {
          Navigator.of(context).pop();
          if (onConfirm != null) onConfirm();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Default icon based on dialog type
    final IconData dialogIcon = icon ?? _getIconForType();
    final Color dialogIconColor = iconColor ?? _getColorForType(theme);

    final defaultContentPadding = EdgeInsets.symmetric(
      horizontal: AppDimensions.paddingL,
      vertical: AppDimensions.paddingM,
    );

    final defaultActionsPadding = EdgeInsets.symmetric(
      horizontal: AppDimensions.paddingL,
      vertical: AppDimensions.paddingM,
    );

    return Dialog(
      backgroundColor: backgroundColor ?? theme.cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusL),
      ),
      insetPadding: EdgeInsets.symmetric(
        horizontal: AppDimensions.paddingL,
        vertical: AppDimensions.paddingXL,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxWidth ?? 400.0,
        ),
        child: scrollable
            ? SingleChildScrollView(
                child: _buildDialogContent(
                    context, dialogIcon, dialogIconColor, defaultContentPadding, defaultActionsPadding))
            : _buildDialogContent(context, dialogIcon, dialogIconColor, defaultContentPadding, defaultActionsPadding),
      ),
    );
  }

  Widget _buildDialogContent(BuildContext context, IconData dialogIcon, Color dialogIconColor,
      EdgeInsets defaultContentPadding, EdgeInsets defaultActionsPadding) {
    final theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header with icon and title
        Padding(
          padding: EdgeInsets.only(
            top: AppDimensions.paddingL,
            left: AppDimensions.paddingL,
            right: AppDimensions.paddingL,
          ),
          child: Column(
            children: [
              Icon(
                dialogIcon,
                size: 40.0,
                color: dialogIconColor,
              ),
              SizedBox(height: AppDimensions.spacingM),
              Text(
                title,
                style: theme.textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),

        // Content section
        Padding(
          padding: contentPadding ?? defaultContentPadding,
          child: _buildContentSection(),
        ),

        // Action buttons
        Padding(
          padding: actionsPadding ?? defaultActionsPadding,
          child: actions != null ? Column(children: actions!) : _buildDefaultActions(context),
        ),
      ],
    );
  }

  Widget _buildContentSection() {
    if (content != null) {
      return content!;
    } else if (message != null) {
      return Text(
        message!,
        style: const TextStyle(fontSize: 16),
        textAlign: TextAlign.center,
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  Widget _buildDefaultActions(BuildContext context) {
    final bool showCancel = onCancel != null || type == DialogType.confirm;

    if (showCancel) {
      return Row(
        mainAxisAlignment: actionsAlignment,
        children: [
          TextButton(
            onPressed: onCancel ?? () => Navigator.of(context).pop(false),
            child: Text(cancelLabel),
          ),
          SizedBox(width: AppDimensions.spacingM),
          ElevatedButton(
            onPressed: onConfirm ?? () => Navigator.of(context).pop(true),
            child: Text(confirmLabel),
          ),
        ],
      );
    } else {
      return Row(
        mainAxisAlignment: actionsAlignment,
        children: [
          ElevatedButton(
            onPressed: onConfirm ?? () => Navigator.of(context).pop(true),
            child: Text(confirmLabel),
          ),
        ],
      );
    }
  }

  IconData _getIconForType() {
    switch (type) {
      case DialogType.alert:
        return Icons.warning_amber_rounded;
      case DialogType.confirm:
        return Icons.help_outline_rounded;
      case DialogType.info:
        return Icons.info_outline_rounded;
      case DialogType.success:
        return Icons.check_circle_outline_rounded;
      case DialogType.error:
        return Icons.error_outline_rounded;
      case DialogType.custom:
      default:
        return Icons.chat_rounded;
    }
  }

  Color _getColorForType(ThemeData theme) {
    switch (type) {
      case DialogType.alert:
        return Colors.orange;
      case DialogType.confirm:
        return Colors.blue;
      case DialogType.info:
        return Colors.blue;
      case DialogType.success:
        return Colors.green;
      case DialogType.error:
        return Colors.red;
      case DialogType.custom:
      default:
        return theme.primaryColor;
    }
  }
}
