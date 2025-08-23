import 'package:bloc/bloc.dart';
import 'package:synclist/src/core/graphql/List/ItemPagination.graphql.dart';
import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/itemPaginationBloc/handler/item_pagination_handler.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_pagination_event.dart';
part 'item_pagination_state.dart';
part 'item_pagination_bloc.freezed.dart';

class ItemPaginationBloc extends Bloc<ItemPaginationEvent, ItemPaginationState> {
  final ListRepository listRepository;
  ItemPaginationBloc({required this.listRepository}) : super(const ItemPaginationState.loading()) {
    final ItemPaginationHandler itemPaginationHandler = ItemPaginationHandler(listRepository: listRepository);
    on<ItemPaginationEvent>((event, emit) => itemPaginationHandler.call(event, emit));
  }
}
