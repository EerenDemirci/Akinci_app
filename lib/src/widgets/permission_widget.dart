import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../core/models/user_permissions_bloc.dart';

/// A widget that conditionally renders its child based on user permissions.
///
/// This widget will only show its child if the current user has at least one
/// of the permissions specified in the [permissions] list.
class PermissionWidget extends StatelessWidget {
  /// The child widget to render if the user has the required permissions.
  final Widget child;

  /// List of permission IDs required to view this widget.
  /// If the user has at least one of these permissions, the child will be shown.
  final List<int> permissions;

  /// An optional widget to display when the user does not have any of the required permissions.
  /// If not provided, an empty SizedBox will be shown.
  final Widget? fallback;

  const PermissionWidget({
    super.key,
    required this.child,
    required this.permissions,
    this.fallback,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserPermissionsBloc, UserPermissionsState>(
      builder: (context, state) {
        // Check if the user has any of the required permissions
        final hasPermission = state.hasAnyPermission(permissions);

        // If the user has at least one of the required permissions, show the child
        if (hasPermission) {
          return child;
        }

        // Otherwise, show the fallback or an empty SizedBox
        return fallback ?? const SizedBox.shrink();
      },
    );
  }
}

/// Extension method for [PermissionWidget] to create a Text widget with permissions
extension PermissionWidgetExtension on PermissionWidget {
  /// Creates a [PermissionWidget] that wraps a [Text] widget
  static PermissionWidget text(
    String text, {
    Key? key,
    required List<int> permissions,
    TextStyle? style,
    Widget? fallback,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return PermissionWidget(
      key: key,
      permissions: permissions,
      fallback: fallback,
      child: Text(
        text,
        style: style,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      ),
    );
  }
}
