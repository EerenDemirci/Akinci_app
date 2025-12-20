import 'package:freezed_annotation/freezed_annotation.dart';

part 'list_customers_model.freezed.dart';
part 'list_customers_model.g.dart';

@freezed
class ListCustomersModel with _$ListCustomersModel {
  const factory ListCustomersModel({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "full_name") required String fullName,
    @JsonKey(name: "balance") required CustomerBalance balance,
    @JsonKey(name: "type") String? type,
    @JsonKey(name: "type_label") String? typeLabel,
  }) = _ListCustomersModel;

  factory ListCustomersModel.fromJson(Map<String, dynamic> json) =>
      _$ListCustomersModelFromJson(json);
}

@freezed
class CustomerBalance with _$CustomerBalance {
  const factory CustomerBalance({
    @JsonKey(name: "balance") required dynamic balance, // int veya String olabilir
    @JsonKey(name: "currency") required String currency,
  }) = _CustomerBalance;

  factory CustomerBalance.fromJson(Map<String, dynamic> json) =>
      _$CustomerBalanceFromJson(json);
}
