part of 'active_list_eod_bloc.dart';

@freezed
class ActiveListEodState with _$ActiveListEodState {
  const factory ActiveListEodState.initial() = _Initial;
  const factory ActiveListEodState.loading() = _Loading;
  const factory ActiveListEodState.loaded(List<ListActiveEodModel> listActiveEod) = _Loaded;
  const factory ActiveListEodState.error(String message) = _Error;
}
