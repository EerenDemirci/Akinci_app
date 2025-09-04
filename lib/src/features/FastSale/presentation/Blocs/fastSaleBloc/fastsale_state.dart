part of 'fastsale_bloc.dart';

@freezed
class FastsaleState with _$FastsaleState {
  const factory FastsaleState.loading() = _Loading;
  const factory FastsaleState.loaded({required List<ListProductsModel> listProducts}) = _Loaded;
  const factory FastsaleState.error({required String message}) = _Error;
}
