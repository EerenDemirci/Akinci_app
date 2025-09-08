import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:synclist/src/features/FastSale/data/models/list_active_eod_model.dart';
import 'package:synclist/src/features/FastSale/data/repositories/fast_sale_repository.dart';
import 'package:synclist/src/features/FastSale/presentation/Blocs/bloc/handler/get_list_active_eod_handler.dart';

part 'active_list_eod_event.dart';
part 'active_list_eod_state.dart';
part 'active_list_eod_bloc.freezed.dart';

class ActiveListEodBloc extends Bloc<ActiveListEodEvent, ActiveListEodState> {
  final FastSaleRepository fastSaleRepository;
  ActiveListEodBloc({required this.fastSaleRepository}) : super(const ActiveListEodState.loading()) {
    final GetListActiveEodHandler getListActiveEodHandler =
        GetListActiveEodHandler(fastSaleRepository: fastSaleRepository);
    on<ActiveListEodEvent>((event, emit) => getListActiveEodHandler.call(event, emit));
  }
}
