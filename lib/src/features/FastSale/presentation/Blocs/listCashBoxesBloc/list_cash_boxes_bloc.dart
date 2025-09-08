import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:synclist/src/features/FastSale/data/models/list_cash_boxes_model.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/listCashBoxesBloc/handler/get_list_cash_boxes_handler.dart';

part 'list_cash_boxes_event.dart';
part 'list_cash_boxes_state.dart';
part 'list_cash_boxes_bloc.freezed.dart';

class ListCashBoxesBloc extends Bloc<ListCashBoxesEvent, ListCashBoxesState> {
  final FastSaleRepository fastSaleRepository;
  ListCashBoxesBloc({required this.fastSaleRepository}) : super(const ListCashBoxesState.loading()) {
    final GetListCashBoxesHandler getListCashBoxesHandler =
        GetListCashBoxesHandler(fastSaleRepository: fastSaleRepository);
    on<ListCashBoxesEvent>((event, emit) => getListCashBoxesHandler.call(event, emit));
  }
}
