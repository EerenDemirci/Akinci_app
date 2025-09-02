part of 'fastsale_bloc.dart';

@freezed
class FastsaleEvent with _$FastsaleEvent {
  const factory FastsaleEvent.getListProducts(
      String? direction, List<String>? filters, int page, int perPage, String search, String sort) = _GetListProducts;
}
