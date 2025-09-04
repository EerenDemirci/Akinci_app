import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/fastSaleBloc/fastsale_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetListHandler {
  final FastSaleRepository fastSaleRepository;

  GetListHandler({required this.fastSaleRepository});
  Future<void> call(FastsaleEvent event, Emitter<FastsaleState> emit) async {
    emit(const FastsaleState.loading());
    try {
      final result = await fastSaleRepository.getListProducts(event.direction, event.filters, event.page, event.perPage, event.search, event.sort);
      if (result?.success ?? false) {
        emit(FastsaleState.loaded(listProducts: result?.data ?? []));
      } else {
        emit(FastsaleState.error(message: result?.message ?? "Bir hata oluştu"));
      }
     
    } catch (e) {
      emit(FastsaleState.error(message: "Error fetching data $e"));
    }
  }
}
