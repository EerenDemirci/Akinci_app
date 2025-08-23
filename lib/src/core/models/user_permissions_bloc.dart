import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// Events
abstract class UserPermissionsEvent extends Equatable {
  const UserPermissionsEvent();

  @override
  List<Object?> get props => [];
}

class SetPermissions extends UserPermissionsEvent {
  final List<int> permissions;

  const SetPermissions(this.permissions);

  @override
  List<Object?> get props => [permissions];
}

class ClearPermissions extends UserPermissionsEvent {}

// State
class UserPermissionsState extends Equatable {
  final List<int> permissions;

  const UserPermissionsState({
    this.permissions = const [],
  });

  /// Check if the user has a specific permission
  bool hasPermission(int permissionId) {
    return permissions.contains(permissionId);
  }

  /// Check if the user has any of the permissions in the list
  bool hasAnyPermission(List<int> permissionIds) {
    if (permissionIds.isEmpty) return true; // If no permissions required, allow access
    return permissionIds.any((id) => permissions.contains(id));
  }

  /// Check if the user has all permissions in the list
  bool hasAllPermissions(List<int> permissionIds) {
    return permissionIds.every((id) => permissions.contains(id));
  }

  UserPermissionsState copyWith({
    List<int>? permissions,
  }) {
    return UserPermissionsState(
      permissions: permissions ?? this.permissions,
    );
  }

  @override
  List<Object?> get props => [permissions];
}

// BLoC
class UserPermissionsBloc extends Bloc<UserPermissionsEvent, UserPermissionsState> {
  UserPermissionsBloc() : super(const UserPermissionsState()) {
    on<SetPermissions>(_onSetPermissions);
    on<ClearPermissions>(_onClearPermissions);
  }

  void _onSetPermissions(SetPermissions event, Emitter<UserPermissionsState> emit) {
    emit(state.copyWith(permissions: event.permissions));
  }

  void _onClearPermissions(ClearPermissions event, Emitter<UserPermissionsState> emit) {
    emit(const UserPermissionsState());
  }
}
//context.read<UserPermissionsBloc>().add(SetPermissions([1, 3, 5])); // Örnek izin listesi