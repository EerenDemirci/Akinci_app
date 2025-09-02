// To parse this JSON data, do
//
//     final loginResponseModel = loginResponseModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
// ignore_for_file: invalid_annotation_target
import 'dart:convert';

part 'login_response_model.freezed.dart';
part 'login_response_model.g.dart';

LoginResponseModel loginResponseModelFromJson(String str) => LoginResponseModel.fromJson(json.decode(str));

String loginResponseModelToJson(LoginResponseModel data) => json.encode(data.toJson());

@freezed
class LoginResponseModel with _$LoginResponseModel {
  const factory LoginResponseModel({
    @JsonKey(name: "success") required bool success,
    @JsonKey(name: "message") required String message,
    @JsonKey(name: "data") required Data data,
    @JsonKey(name: "user") User? user,
  }) = _LoginResponseModel;

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) => _$LoginResponseModelFromJson(json);
}

@freezed
class Data with _$Data {
  const factory Data({
    @JsonKey(name: "user") User? user,
    @JsonKey(name: "token") required String token,
    @JsonKey(name: "token_type") required String tokenType,
    @JsonKey(name: "expires_in") required int expiresIn,
  }) = _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}

@freezed
class User with _$User {
  const factory User({
    @JsonKey(name: "id") required int? id,
    @JsonKey(name: "name") required String? name,
    @JsonKey(name: "email") required String? email,
    @JsonKey(name: "phone_number") required dynamic phoneNumber,
    @JsonKey(name: "avatar_url") required String? avatarUrl,
    @JsonKey(name: "email_verified_at") required DateTime? emailVerifiedAt,
    @JsonKey(name: "roles") required List<String>? roles,
    @JsonKey(name: "created_at") required DateTime? createdAt,
    @JsonKey(name: "updated_at") required DateTime? updatedAt,
    @JsonKey(name: "company") required Company? company,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

@freezed
class Company with _$Company {
  const factory Company({
    @JsonKey(name: "id") required int? id,
    @JsonKey(name: "name") required String? name,
    @JsonKey(name: "trade_name") required String? tradeName,
    @JsonKey(name: "tax_number") required String? taxNumber,
    @JsonKey(name: "tax_office") required String? taxOffice,
    @JsonKey(name: "phone") required String? phone,
    @JsonKey(name: "email") required String? email,
    @JsonKey(name: "address") required String? address,
    @JsonKey(name: "is_active") required bool? isActive,
  }) = _Company;

  factory Company.fromJson(Map<String, dynamic> json) => _$CompanyFromJson(json);
}
