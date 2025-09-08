import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:synclist/src/features/FastSale/data/models/list_active_eod_model.dart';

import '../../features/FastSale/data/models/list_cash_boxes_model.dart';

part 'base_response.g.dart';

// ignore_for_file: lines_longer_than_80_chars

@JsonSerializable(genericArgumentFactories: true)
class BaseResponse<T> {
  BaseResponse({
    required this.data,
    required this.message,
    required this.success,
    this.meta,
    this.user,
  });

  factory BaseResponse.fromJson(Map<String, dynamic> json, T Function(dynamic) fromJsonT) {
    return _$BaseResponseFromJson(json, fromJsonT);
  }
  @JsonKey(name: 'data')
  final T? data;

  @JsonKey(name: 'message')
  final dynamic message;

  @JsonKey(name: 'success')
  final bool? success;
  @JsonKey(name: 'meta')
  final Meta? meta;
  @JsonKey(name: 'user')
  final User? user;

  Map<String, dynamic> toJson(Object? Function(T) toJsonT) {
    return _$BaseResponseToJson(this, toJsonT);
  }
}
