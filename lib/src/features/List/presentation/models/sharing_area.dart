import 'package:synclist/src/core/graphql/List/workspaces_list.graphql.dart';

class SharingArea {
  final String id;
  final String name;
  final List<Query_WorkspacesWithLists_workspacesWithLists_users> users;

  const SharingArea({
    required this.id,
    required this.name,
    required this.users,
  });

  SharingArea copyWith({
    String? id,
    String? name,
    List<Query_WorkspacesWithLists_workspacesWithLists_users>? users,
  }) {
    return SharingArea(
      id: id ?? this.id,
      name: name ?? this.name,
      users: users ?? this.users,
    );
  }
}
