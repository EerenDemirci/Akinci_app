part of 'list_cash_boxes_bloc.dart';

@freezed
class ListCashBoxesState with _$ListCashBoxesState {
  const factory ListCashBoxesState.loading() = _Loading;
  const factory ListCashBoxesState.loaded({required List<ListCashBoxesModel> cashBoxes}) = _Loaded;
  const factory ListCashBoxesState.error({required String error}) = _Error;
}
