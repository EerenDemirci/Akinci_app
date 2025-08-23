import 'package:bloc/bloc.dart';
import 'package:synclist/src/core/graphql/List/MGetWorkspaceId.graphql.dart';
import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/workspaceIdBloc/handler/get_workspace_id_handler.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'workspace_id_event.dart';
part 'workspace_id_state.dart';
part 'workspace_id_bloc.freezed.dart';

class WorkspaceIdBloc extends Bloc<WorkspaceIdEvent, WorkspaceIdState> {
  final ListRepository listRepository;
  WorkspaceIdBloc({required this.listRepository}) : super(const WorkspaceIdState.loading()) {
    final GetWorkspaceIdHandler getWorkspaceIdHandler = GetWorkspaceIdHandler(listRepository: listRepository);
    on<WorkspaceIdEvent>((event, emit) => getWorkspaceIdHandler.call(event, emit));
  }
}
