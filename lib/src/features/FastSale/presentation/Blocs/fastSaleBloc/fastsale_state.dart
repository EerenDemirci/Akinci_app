part of 'fastsale_bloc.dart';

@freezed
class FastsaleState with _$FastsaleState {
  const factory FastsaleState.loading() = _Loading;
  const factory FastsaleState.loaded({
    required List<ListProductsModel> listProducts,
    required List<ListProductsModel> allProducts, // Tüm ürünler (filtreleme için)
  }) = _Loaded;
  const factory FastsaleState.error({required String message}) = _Error;
}
