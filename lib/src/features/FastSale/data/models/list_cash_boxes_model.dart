// To parse this JSON data, do
//
//     final listCashBoxesModel = listCashBoxesModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'list_cash_boxes_model.freezed.dart';
part 'list_cash_boxes_model.g.dart';

ListCashBoxesModel listCashBoxesModelFromJson(String str) => ListCashBoxesModel.fromJson(json.decode(str));

String listCashBoxesModelToJson(ListCashBoxesModel data) => json.encode(data.toJson());

@freezed
class ListCashBoxesModel with _$ListCashBoxesModel {
  const factory ListCashBoxesModel({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "type") required Type type,
    @JsonKey(name: "currency") required Currency currency,
    @JsonKey(name: "branch_id") required int branchId,
    @JsonKey(name: "color") required String color,
    @JsonKey(name: "iban") required dynamic iban,
    @JsonKey(name: "is_active") required bool isActive,
    @JsonKey(name: "balance") required int balance,
    @JsonKey(name: "created_at") required DateTime createdAt,
    @JsonKey(name: "updated_at") required DateTime updatedAt,
    @JsonKey(name: "branch") required Branch branch,
    @JsonKey(name: "has_active_session") required bool hasActiveSession,
    @JsonKey(name: "active_session") ActiveSession? activeSession,
  }) = _ListCashBoxesModel;

  factory ListCashBoxesModel.fromJson(Map<String, dynamic> json) => _$ListCashBoxesModelFromJson(json);
}

@freezed
class ActiveSession with _$ActiveSession {
  const factory ActiveSession({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "session_date") required DateTime sessionDate,
    @JsonKey(name: "opened_at") required DateTime openedAt,
    @JsonKey(name: "status") required ActiveSessionStatus status,
  }) = _ActiveSession;

  factory ActiveSession.fromJson(Map<String, dynamic> json) => _$ActiveSessionFromJson(json);
}

@freezed
class ActiveSessionStatus with _$ActiveSessionStatus {
  const factory ActiveSessionStatus({
    @JsonKey(name: "value") required String value,
    @JsonKey(name: "label") required String label,
  }) = _ActiveSessionStatus;

  factory ActiveSessionStatus.fromJson(Map<String, dynamic> json) => _$ActiveSessionStatusFromJson(json);
}

@freezed
class Branch with _$Branch {
  const factory Branch({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "is_active") required bool isActive,
  }) = _Branch;

  factory Branch.fromJson(Map<String, dynamic> json) => _$BranchFromJson(json);
}

@freezed
class Currency with _$Currency {
  const factory Currency({
    @JsonKey(name: "value") required String value,
    @JsonKey(name: "label") required String label,
    @JsonKey(name: "symbol") required String symbol,
  }) = _Currency;

  factory Currency.fromJson(Map<String, dynamic> json) => _$CurrencyFromJson(json);
}

@freezed
class Type with _$Type {
  const factory Type({
    @JsonKey(name: "value") required String value,
    @JsonKey(name: "label") required String label,
  }) = _Type;

  factory Type.fromJson(Map<String, dynamic> json) => _$TypeFromJson(json);
}

@freezed
class Meta with _$Meta {
  const factory Meta({
    @JsonKey(name: "searchableColumns") required List<String> searchableColumns,
    @JsonKey(name: "sortableColumns") required List<String> sortableColumns,
    @JsonKey(name: "filters") required dynamic filters,
    @JsonKey(name: "availableFilters") required List<AvailableFilter> availableFilters,
    @JsonKey(name: "exportables") required List<dynamic> exportables,
    @JsonKey(name: "aggregations") required dynamic aggregations,
    @JsonKey(name: "scoutEnabled") required bool scoutEnabled,
    @JsonKey(name: "current_page") required int currentPage,
    @JsonKey(name: "last_page") required int lastPage,
    @JsonKey(name: "total") required int total,
    @JsonKey(name: "per_page") required int perPage,
    @JsonKey(name: "from") required int from,
    @JsonKey(name: "to") required int to,
    @JsonKey(name: "total_pages") required int totalPages,
    @JsonKey(name: "per_page_options") required List<int> perPageOptions,
    @JsonKey(name: "prefix") required String prefix,
    @JsonKey(name: "debounceDelay") required int debounceDelay,
  }) = _Meta;

  factory Meta.fromJson(Map<String, dynamic> json) => _$MetaFromJson(json);
}

@freezed
class AvailableFilter with _$AvailableFilter {
  const factory AvailableFilter({
    @JsonKey(name: "type") required String type,
    @JsonKey(name: "column") required String column,
    @JsonKey(name: "label") required String label,
    @JsonKey(name: "options") required List<Type> options,
    @JsonKey(name: "default") required dynamic availableFilterDefault,
    @JsonKey(name: "multiple") required bool multiple,
    @JsonKey(name: "placeholder") required String placeholder,
    @JsonKey(name: "selectedValue") required dynamic selectedValue,
  }) = _AvailableFilter;

  factory AvailableFilter.fromJson(Map<String, dynamic> json) => _$AvailableFilterFromJson(json);
}
