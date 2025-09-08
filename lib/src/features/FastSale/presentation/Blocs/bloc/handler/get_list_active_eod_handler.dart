import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/bloc/active_list_eod_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetListActiveEodHandler {
  final FastSaleRepository fastSaleRepository;

  GetListActiveEodHandler({required this.fastSaleRepository});
  Future<void> call(ActiveListEodEvent event, Emitter<ActiveListEodState> emit) async {
    emit(const ActiveListEodState.loading());
    try {
      final result = await fastSaleRepository.getListActiveEod();
      if (result?.success ?? false) {
        emit(ActiveListEodState.loaded(result?.data ?? []));
      } else {
        emit(ActiveListEodState.error(result?.message ?? "Bir hata oluştu"));
      }
    } catch (e) {
      emit(ActiveListEodState.error("Error fetching data $e"));
    }
  }
}
