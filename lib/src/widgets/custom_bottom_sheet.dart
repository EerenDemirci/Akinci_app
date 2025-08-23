import 'package:flutter/material.dart';
import '../constant/app_dimensions.dart';

class CustomBottomSheet extends StatelessWidget {
  final Widget? title;
  final Widget? content;
  final List<Widget>? actions;
  final Widget? header;
  final Widget? footer;
  final bool isDismissible;
  final bool enableDrag;
  final double? initialChildSize;
  final double? minChildSize;
  final double? maxChildSize;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final bool isScrollable;
  final EdgeInsets? contentPadding;
  final bool showDragHandle;
  final bool showCloseButton;
  final VoidCallback? onClose;
  final bool showHeaderDivider;
  final bool showFooterDivider;
  final double elevation;
  final Color? barrierColor;

  const CustomBottomSheet({
    Key? key,
    this.title,
    this.content,
    this.actions,
    this.header,
    this.footer,
    this.isDismissible = true,
    this.enableDrag = true,
    this.initialChildSize = 0.5,
    this.minChildSize = 0.25,
    this.maxChildSize = 0.9,
    this.borderRadius,
    this.backgroundColor,
    this.isScrollable = true,
    this.contentPadding,
    this.showDragHandle = true,
    this.showCloseButton = true,
    this.onClose,
    this.showHeaderDivider = true,
    this.showFooterDivider = true,
    this.elevation = 8.0,
    this.barrierColor,
  }) : super(key: key);

  // Static method to show the bottom sheet
  static Future<T?> show<T>({
    required BuildContext context,
    Widget? title,
    Widget? content,
    List<Widget>? actions,
    Widget? header,
    Widget? footer,
    bool isDismissible = true,
    bool enableDrag = true,
    double? initialChildSize = 0.5,
    double? minChildSize = 0.25,
    double? maxChildSize = 0.9,
    BorderRadius? borderRadius,
    Color? backgroundColor,
    bool isScrollable = true,
    EdgeInsets? contentPadding,
    bool showDragHandle = true,
    bool showCloseButton = true,
    VoidCallback? onClose,
    bool showHeaderDivider = true,
    bool showFooterDivider = true,
    double elevation = 8.0,
    Color? barrierColor,
  }) {
    return showModalBottomSheet<T>(
      context: context,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: barrierColor,
      builder: (BuildContext context) {
        return CustomBottomSheet(
          title: title,
          content: content,
          actions: actions,
          header: header,
          footer: footer,
          isDismissible: isDismissible,
          enableDrag: enableDrag,
          initialChildSize: initialChildSize,
          minChildSize: minChildSize,
          maxChildSize: maxChildSize,
          borderRadius: borderRadius,
          backgroundColor: backgroundColor,
          isScrollable: isScrollable,
          contentPadding: contentPadding,
          showDragHandle: showDragHandle,
          showCloseButton: showCloseButton,
          onClose: onClose ?? () => Navigator.of(context).pop(),
          showHeaderDivider: showHeaderDivider,
          showFooterDivider: showFooterDivider,
          elevation: elevation,
          barrierColor: barrierColor,
        );
      },
    );
  }

  // Factory method for simple content bottom sheet
  static Future<T?> showContent<T>({
    required BuildContext context,
    required Widget content,
    String? titleText,
    bool isDismissible = true,
    bool enableDrag = true,
    double? initialChildSize,
    Color? backgroundColor,
    EdgeInsets? contentPadding,
  }) {
    return show<T>(
      context: context,
      title: titleText != null
          ? Text(
              titleText,
              style: Theme.of(context).textTheme.titleLarge,
            )
          : null,
      content: content,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      initialChildSize: initialChildSize,
      backgroundColor: backgroundColor,
      contentPadding: contentPadding,
    );
  }

  // Factory method for confirmation bottom sheet
  static Future<bool?> showConfirmation({
    required BuildContext context,
    required String titleText,
    required String messageText,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
    Color? confirmColor,
    double? initialChildSize = 0.4,
  }) {
    return show<bool>(
      context: context,
      initialChildSize: initialChildSize,
      title: Text(
        titleText,
        style: Theme.of(context).textTheme.titleLarge,
      ),
      content: Text(
        messageText,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(cancelText),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(true),
          style: confirmColor != null ? ElevatedButton.styleFrom(backgroundColor: confirmColor) : null,
          child: Text(confirmText),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final defaultBorderRadius = BorderRadius.only(
      topLeft: Radius.circular(AppDimensions.radiusL),
      topRight: Radius.circular(AppDimensions.radiusL),
    );

    final effectiveBorderRadius = borderRadius ?? defaultBorderRadius;
    final effectiveBackgroundColor = backgroundColor ?? theme.cardColor;

    final defaultContentPadding = EdgeInsets.all(AppDimensions.paddingL);
    final effectiveContentPadding = contentPadding ?? defaultContentPadding;

    return GestureDetector(
      onTap: isDismissible ? () => Navigator.of(context).pop() : null,
      behavior: HitTestBehavior.opaque,
      child: GestureDetector(
        onTap: () {}, // Prevent taps from dismissing modal
        child: DraggableScrollableSheet(
          initialChildSize: initialChildSize!,
          minChildSize: minChildSize!,
          maxChildSize: maxChildSize!,
          expand: false,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: effectiveBackgroundColor,
                borderRadius: effectiveBorderRadius,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: elevation,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Drag handle
                  if (showDragHandle)
                    Container(
                      margin: EdgeInsets.only(top: AppDimensions.paddingM),
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: theme.dividerColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),

                  // Custom header or title header
                  if (header != null)
                    _buildHeaderSection(header!, theme)
                  else if (title != null)
                    _buildTitleSection(title!, theme),

                  // Content
                  Expanded(
                    child: isScrollable
                        ? SingleChildScrollView(
                            controller: scrollController,
                            padding: effectiveContentPadding,
                            child: content ?? const SizedBox.shrink(),
                          )
                        : Padding(
                            padding: effectiveContentPadding,
                            child: content ?? const SizedBox.shrink(),
                          ),
                  ),

                  // Footer or actions
                  if (footer != null)
                    _buildFooterSection(footer!, theme)
                  else if (actions != null && actions!.isNotEmpty)
                    _buildActionsSection(actions!, theme),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTitleSection(Widget title, ThemeData theme) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: AppDimensions.paddingM,
            left: AppDimensions.paddingL,
            right: AppDimensions.paddingL,
            bottom: AppDimensions.paddingM,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: title),
              if (showCloseButton)
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: onClose,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
            ],
          ),
        ),
        if (showHeaderDivider) Divider(height: 1, thickness: 1, color: theme.dividerColor),
      ],
    );
  }

  Widget _buildHeaderSection(Widget header, ThemeData theme) {
    return Column(
      children: [
        header,
        if (showHeaderDivider) Divider(height: 1, thickness: 1, color: theme.dividerColor),
      ],
    );
  }

  Widget _buildFooterSection(Widget footer, ThemeData theme) {
    return Column(
      children: [
        if (showFooterDivider) Divider(height: 1, thickness: 1, color: theme.dividerColor),
        footer,
      ],
    );
  }

  Widget _buildActionsSection(List<Widget> actions, ThemeData theme) {
    return Column(
      children: [
        if (showFooterDivider) Divider(height: 1, thickness: 1, color: theme.dividerColor),
        Padding(
          padding: EdgeInsets.all(AppDimensions.paddingL),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: actions.map((action) {
              final index = actions.indexOf(action);
              if (index > 0) {
                return Padding(
                  padding: EdgeInsets.only(left: AppDimensions.paddingM),
                  child: action,
                );
              }
              return action;
            }).toList(),
          ),
        ),
      ],
    );
  }
}
