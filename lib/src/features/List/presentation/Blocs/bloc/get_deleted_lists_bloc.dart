import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:synclist/src/core/graphql/List/GetDeletedLists.graphql.dart';
import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/bloc/handler/get_deleted_lists_handler.dart';

part 'get_deleted_lists_event.dart';
part 'get_deleted_lists_state.dart';
part 'get_deleted_lists_bloc.freezed.dart';

class GetDeletedListsBloc extends Bloc<GetDeletedListsEvent, GetDeletedListsState> {
  final ListRepository listRepository;
  GetDeletedListsBloc({required this.listRepository}) : super(const GetDeletedListsState.loading()) {
    final GetDeletedListsHandler getDeletedListsHandler = GetDeletedListsHandler(listRepository: listRepository);
    on<GetDeletedListsEvent>((event, emit) => getDeletedListsHandler.call(event, emit));
  }
}
