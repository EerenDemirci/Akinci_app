import 'package:synclist/src/features/List/domain/repositories/list_repository.dart';
import 'package:synclist/src/features/List/presentation/Blocs/getListDetailsBloc/get_list_details_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetListDetailsHandler {
  final ListRepository listRepository;

  GetListDetailsHandler({required this.listRepository});
  Future<void> call(GetListDetailsEvent event, Emitter<GetListDetailsState> emit) async {
    emit(const GetListDetailsState.loading());
    try {
      final result = await listRepository.getListDetails(event.listId);

      // ignore: unrelated_type_equality_checks
      if (result?.hasException ?? false) {
        emit(GetListDetailsState.error(error: result?.exception?.graphqlErrors.first.message ?? "Bir hata oluştu"));
      } else {
        final listDetails = result?.parsedData?.mGetListDetails;
        if (listDetails != null) {
          emit(GetListDetailsState.loaded(listDetails: listDetails));
        } else {
          emit(const GetListDetailsState.error(error: "Liste detayları bulunamadı"));
        }
      }
    } catch (e) {
      emit(GetListDetailsState.error(error: "Error fetching data $e"));
    }
  }
}
