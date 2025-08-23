import 'package:bloc/bloc.dart';
import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/GetWorkspacesWithListsBloc/handler/get_workspaces_with_lists_handler.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/graphql/List/workspaces_list.graphql.dart';

part 'get_workspaces_with_lists_event.dart';
part 'get_workspaces_with_lists_state.dart';
part 'get_workspaces_with_lists_bloc.freezed.dart';

class GetWorkspacesWithListsBloc extends Bloc<GetWorkspacesWithListsEvent, GetWorkspacesWithListsState> {
  final ListRepository listRepository;
  GetWorkspacesWithListsBloc({required this.listRepository}) : super(const GetWorkspacesWithListsState.loading()) {
    final GetWorkspacesWithListsHandler getWorkspacesWithListsHandler =
        GetWorkspacesWithListsHandler(listRepository: listRepository);
    on<GetWorkspacesWithListsEvent>((event, emit) => getWorkspacesWithListsHandler.call(event, emit));
  }
}
