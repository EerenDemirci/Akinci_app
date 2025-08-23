import 'package:freezed_annotation/freezed_annotation.dart';

part 'base_response.g.dart';

// ignore_for_file: lines_longer_than_80_chars

@JsonSerializable(genericArgumentFactories: true)
class BaseResponse<T> {
  BaseResponse({
    required this.data,
    required this.message,
    required this.success,
  });

  factory BaseResponse.fromJson(Map<String, dynamic> json, T Function(dynamic) fromJsonT) {
    return _$BaseResponseFromJson(json, fromJsonT);
  }
  @JsonKey(name: 'datas')
  final T? data;

  @JsonKey(name: 'message')
  final dynamic message;

  @JsonKey(name: 'success')
  final bool? success;

  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return _$BaseResponseToJson(this, toJsonT);
  }
}
