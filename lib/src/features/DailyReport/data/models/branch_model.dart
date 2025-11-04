// To parse this JSON data, do
//
//     final branchModel = branchModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'branch_model.freezed.dart';
part 'branch_model.g.dart';

BranchModel branchModelFromJson(String str) => BranchModel.fromJson(json.decode(str));

String branchModelToJson(BranchModel data) => json.encode(data.toJson());

@freezed
class BranchModel with _$BranchModel {
  const factory BranchModel({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "address") required dynamic address,
    @JsonKey(name: "city") required dynamic city,
    @JsonKey(name: "district") required dynamic district,
    @JsonKey(name: "postal_code") required dynamic postalCode,
    @JsonKey(name: "phone") required dynamic phone,
    @JsonKey(name: "email") required dynamic email,
    @JsonKey(name: "tax_office") required dynamic taxOffice,
    @JsonKey(name: "tax_number") required dynamic taxNumber,
    @JsonKey(name: "is_default") required bool isDefault,
    @JsonKey(name: "is_retail") required bool isRetail,
    @JsonKey(name: "is_active") required bool isActive,
    @JsonKey(name: "created_at") required String createdAt,
    @JsonKey(name: "updated_at") required String updatedAt,
  }) = _BranchModel;

  factory BranchModel.fromJson(Map<String, dynamic> json) => _$BranchModelFromJson(json);
}

