part of 'get_list_details_bloc.dart';

@freezed
class GetListDetailsState with _$GetListDetailsState {
  const factory GetListDetailsState.loading() = _Loading;
  const factory GetListDetailsState.loaded({required Query_MGetListDetails_mGetListDetails listDetails}) = _Loaded;
  const factory GetListDetailsState.error({required String error}) = _Error;
}
