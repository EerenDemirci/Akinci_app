import 'package:synclist/src/core/graphql/List/workspaces_list.graphql.dart';

class ShoppingList {
  final String id;
  final String title;
  final String date;
  final List<Query_WorkspacesWithLists_workspacesWithLists_users> users;
  final int totalItems;
  final int completedItems;

  ShoppingList({
    required this.id,
    required this.title,
    required this.date,
    required this.users,
    required this.totalItems,
    required this.completedItems,
  });

  double get progress => totalItems > 0 ? completedItems / totalItems : 0;

  ShoppingList copyWith({
    String? title,
    String? date,
    List<Query_WorkspacesWithLists_workspacesWithLists_users>? users,
    int? totalItems,
    int? completedItems,
  }) {
    return ShoppingList(
      id: id,
      title: title ?? this.title,
      date: date ?? this.date,
      users: users ?? this.users,
      totalItems: totalItems ?? this.totalItems,
      completedItems: completedItems ?? this.completedItems,
    );
  }
}
