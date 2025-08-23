# Permission Widget

The `PermissionWidget` is a component that conditionally renders its child based on whether the current user has at least one of the specified permissions.

## Features

- Conditionally render widgets based on user permissions
- Support for multiple permission checks
- Optional fallback widget when the user doesn't have the required permissions
- Convenience extension methods for common widgets

## Usage

### Basic Usage

```dart
PermissionWidget(
  permissions: [1000, 1010], // Permission numbers to check
  child: Text("This text is only visible if the user has permission 1000 or 1010"),
  fallback: Text("You don't have permission to view this content"), // Optional
)
```

### With Text Extension

```dart
PermissionWidgetExtension.text(
  "This is a demo text", 
  permissions: [1000, 1010],
  style: TextStyle(fontWeight: FontWeight.bold),
)
```

### Real-world Example

```dart
// A button that's only visible to users with admin permissions
PermissionWidget(
  permissions: [1000], // Assuming 1000 is the admin permission number
  child: ElevatedButton(
    onPressed: () {
      // Perform admin action
    },
    child: Text('Admin Action'),
  ),
)
```

## Setting User Permissions

Permissions are managed through the `UserPermissionsBloc`. Typically, you would set the user's permissions after they log in, based on data from your API:

```dart
// After successful login
final userPermissions = [1000, 1002, 1005]; // Get from API
context.read<UserPermissionsBloc>().add(SetPermissions(userPermissions));
```

## Permission Management

The `UserPermissionsBloc` provides methods to check for permissions:

- `hasPermission(int permissionId)`: Checks if the user has a specific permission
- `hasAnyPermission(List<int> permissionIds)`: Checks if the user has at least one of the specified permissions
- `hasAllPermissions(List<int> permissionIds)`: Checks if the user has all of the specified permissions

## Integration with Login

When implementing this in your application, you should update the user permissions after login. Add code like this in your login success handler:

```dart
// After successful login API call
if (response.isSuccess && response.data?.permissions != null) {
  // Convert the permissions to a list of integers if needed
  final List<int> userPermissions = response.data!.permissions;
  
  // Update the permissions in the bloc
  context.read<UserPermissionsBloc>().add(SetPermissions(userPermissions));
}
``` 