import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../core/models/user_permissions_bloc.dart';
import 'permission_widget.dart';

class PermissionWidgetExample extends StatelessWidget {
  const PermissionWidgetExample({super.key});

  @override
  Widget build(BuildContext context) {
    // Example of setting permissions (this would typically be done after user login)
    // Here we're simulating that the user has permissions with IDs 1000, 1002, and 1005
    Future.microtask(() {
      context.read<UserPermissionsBloc>().add(
            const SetPermissions([1000, 1002, 1005]),
          );
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Permission Widget Example'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Examples of using PermissionWidget

            // Example 1: Button that requires permission 1000
            PermissionWidget(
              permissions: const [1000],
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Button with Permission 1000'),
              ),
              fallback: const Text('You do not have permission to see this button'),
            ),

            const SizedBox(height: 16),

            // Example 2: Text that requires permission 1001
            // This will not be visible since the user doesn't have permission 1001
            PermissionWidget(
              permissions: const [1001],
              child: const Text('This text requires permission 1001'),
              fallback: const Text('You need permission 1001 to see the content'),
            ),

            const SizedBox(height: 16),

            // Example 3: Widget that requires either permission 1002 or 1003
            // This will be visible since the user has permission 1002
            PermissionWidget(
              permissions: const [1002, 1003],
              child: const Card(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text('This card is visible with either permission 1002 or 1003'),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Example 4: Using the extension method to create a Text widget with permission
            PermissionWidgetExtension.text(
              'This text is created using the extension method and requires permission 1005',
              permissions: const [1005],
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 32),

            // Control panel to modify permissions for testing
            const Text('Test Permission Controls:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),

            // Display current permissions
            BlocBuilder<UserPermissionsBloc, UserPermissionsState>(
              builder: (context, state) {
                return Text('Current permissions: ${state.permissions.join(', ')}');
              },
            ),

            const SizedBox(height: 16),

            // Add permission button
            ElevatedButton(
              onPressed: () {
                // Get current permissions
                final currentPermissions = context.read<UserPermissionsBloc>().state.permissions.toList();

                // Add permission 1001 if it doesn't exist
                if (!currentPermissions.contains(1001)) {
                  currentPermissions.add(1001);
                  context.read<UserPermissionsBloc>().add(
                        SetPermissions(currentPermissions),
                      );
                }
              },
              child: const Text('Add Permission 1001'),
            ),

            const SizedBox(height: 8),

            // Remove all permissions button
            ElevatedButton(
              onPressed: () {
                context.read<UserPermissionsBloc>().add(ClearPermissions());
              },
              child: const Text('Clear All Permissions'),
            ),
          ],
        ),
      ),
    );
  }
}
