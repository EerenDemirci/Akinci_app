import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:synclist/src/features/FastSale/data/models/list_products_model.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/fastSaleBloc/handler/get_list_handler.dart';

part 'fastsale_event.dart';
part 'fastsale_state.dart';
part 'fastsale_bloc.freezed.dart';

class FastsaleBloc extends Bloc<FastsaleEvent, FastsaleState> {
  final FastSaleRepository fastSaleRepository;
  FastsaleBloc({required this.fastSaleRepository}) : super(const FastsaleState.loading()) {
    final GetListHandler getListHandler = GetListHandler(fastSaleRepository: fastSaleRepository);
    on<FastsaleEvent>((event, emit) => getListHandler.call(event, emit));
  }
}
