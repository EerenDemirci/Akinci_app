import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/listCashBoxesBloc/list_cash_boxes_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetListCashBoxesHandler {
  final FastSaleRepository fastSaleRepository;

  GetListCashBoxesHandler({required this.fastSaleRepository});
  Future<void> call(ListCashBoxesEvent event, Emitter<ListCashBoxesState> emit) async {
    emit(const ListCashBoxesState.loading());
    try {
      final result = await fastSaleRepository.getListCashBoxes();
      if (result?.success ?? false) {
        emit(ListCashBoxesState.loaded(cashBoxes: result?.data ?? []));
      } else {
        emit(ListCashBoxesState.error(error: result?.message ?? "Bir hata oluştu"));
      }
    } catch (e) {
      emit(ListCashBoxesState.error(error: "Error fetching data $e"));
    }
  }
}
