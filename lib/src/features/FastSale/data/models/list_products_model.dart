// To parse this JSON data, do
//
//     final listProductsModel = listProductsModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'list_products_model.freezed.dart';
part 'list_products_model.g.dart';

ListProductsModel listProductsModelFromJson(String str) => ListProductsModel.fromJson(json.decode(str));

String listProductsModelToJson(ListProductsModel data) => json.encode(data.toJson());

@freezed
class ListProductsModel with _$ListProductsModel {
  const factory ListProductsModel({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "company_id") required int companyId,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "sku") required String? sku,
    @JsonKey(name: "barcode") required String? barcode,
    @JsonKey(name: "description") required dynamic description,
    @JsonKey(name: "is_weighted") required bool isWeighted,
    @JsonKey(name: "type") required Type? type,
    @JsonKey(name: "is_active") required bool isActive,
    @JsonKey(name: "gtip_code") required dynamic gtipCode,
    @JsonKey(name: "shelf_number") required dynamic shelfNumber,
    @JsonKey(name: "origin") required dynamic origin,
    @JsonKey(name: "critical_stock_level") required String? criticalStockLevel,
    @JsonKey(name: "account_buying_price") required int? accountBuyingPrice,
    @JsonKey(name: "account_selling_price") required int? accountSellingPrice,
    @JsonKey(name: "account_tax_rate") required TaxRate? accountTaxRate,
    @JsonKey(name: "account_currency") required Currency? accountCurrency,
    @JsonKey(name: "retail_buying_price") required int? retailBuyingPrice,
    @JsonKey(name: "retail_selling_price") required int? retailSellingPrice,
    @JsonKey(name: "retail_tax_rate") required TaxRate? retailTaxRate,
    @JsonKey(name: "retail_currency") required Currency? retailCurrency,
    @JsonKey(name: "unit_code") required Type? unitCode,
    @JsonKey(name: "stock_quantity") required int? stockQuantity,
    @JsonKey(name: "created_at") required DateTime? createdAt,
    @JsonKey(name: "updated_at") required DateTime? updatedAt,
    @JsonKey(name: "status") required Status? status,
  }) = _ListProductsModel;

  factory ListProductsModel.fromJson(Map<String, dynamic> json) => _$ListProductsModelFromJson(json);
}

@freezed
class Currency with _$Currency {
  const factory Currency({
    @JsonKey(name: "value") required String? value,
    @JsonKey(name: "label") required String? label,
    @JsonKey(name: "symbol") required String? symbol,
  }) = _Currency;

  factory Currency.fromJson(Map<String, dynamic> json) => _$CurrencyFromJson(json);
}

@freezed
class TaxRate with _$TaxRate {
  const factory TaxRate({
    @JsonKey(name: "value") required String? value,
    @JsonKey(name: "label") required String? label,
    @JsonKey(name: "percentage") required int? percentage,
  }) = _TaxRate;

  factory TaxRate.fromJson(Map<String, dynamic> json) => _$TaxRateFromJson(json);
}

@freezed
class Status with _$Status {
  const factory Status({
    @JsonKey(name: "value") required String? value,
    @JsonKey(name: "label") required String? label,
    @JsonKey(name: "color") required String? color,
  }) = _Status;

  factory Status.fromJson(Map<String, dynamic> json) => _$StatusFromJson(json);
}

@freezed
class Type with _$Type {
  const factory Type({
    @JsonKey(name: "value") required String? value,
    @JsonKey(name: "label") required String? label,
  }) = _Type;

  factory Type.fromJson(Map<String, dynamic> json) => _$TypeFromJson(json);
}

@freezed
class Meta with _$Meta {
  const factory Meta({
    @JsonKey(name: "searchableColumns") required List<String>? searchableColumns,
    @JsonKey(name: "sortableColumns") required List<String>? sortableColumns,
    @JsonKey(name: "filters") required List<dynamic> filters,
    @JsonKey(name: "availableFilters") required List<AvailableFilter>? availableFilters,
    @JsonKey(name: "exportables") required List<dynamic>? exportables,
    @JsonKey(name: "aggregations") required dynamic? aggregations,
    @JsonKey(name: "scoutEnabled") required bool scoutEnabled,
    @JsonKey(name: "current_page") required int? currentPage,
    @JsonKey(name: "last_page") required int? lastPage,
    @JsonKey(name: "total") required int? total,
    @JsonKey(name: "per_page") required int? perPage,
    @JsonKey(name: "from") required int? from,
    @JsonKey(name: "to") required int? to,
    @JsonKey(name: "total_pages") required int? totalPages,
    @JsonKey(name: "per_page_options") required List<int>? perPageOptions,
    @JsonKey(name: "prefix") required String? prefix,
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
