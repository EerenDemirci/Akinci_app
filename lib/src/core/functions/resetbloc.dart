import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:synclist/src/features/List/presentation/Blocs/GetWorkspacesWithListsBloc/get_workspaces_with_lists_bloc.dart';
import 'package:synclist/src/features/Settings/presentation/Blocs/bloc/get_user_bloc.dart';

void resetBloc(BuildContext context) {
  context.read<GetWorkspacesWithListsBloc>().add(const GetWorkspacesWithListsEvent.getWorkspacesWithLists());
  context.read<GetUserBloc>().add(const GetUserEvent.getUser());
}
