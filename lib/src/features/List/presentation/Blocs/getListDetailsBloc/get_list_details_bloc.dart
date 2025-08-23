import 'package:bloc/bloc.dart';
import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/getListDetailsBloc/handler/get_list_details_handler.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/graphql/List/mGetListDetails.graphql.dart';

part 'get_list_details_event.dart';
part 'get_list_details_state.dart';
part 'get_list_details_bloc.freezed.dart';

class GetListDetailsBloc extends Bloc<GetListDetailsEvent, GetListDetailsState> {
  final ListRepository listRepository;
  GetListDetailsBloc({required this.listRepository}) : super(const GetListDetailsState.loading()) {
    final GetListDetailsHandler getListDetailsHandler = GetListDetailsHandler(listRepository: listRepository);
    on<GetListDetailsEvent>((event, emit) => getListDetailsHandler.call(event, emit));
  }
}
