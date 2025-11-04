// To parse this JSON data, do
//
//     final barcodeProcessModel = barcodeProcessModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'barcode_process_model.freezed.dart';
part 'barcode_process_model.g.dart';

@freezed
class BarcodeProcessModel with _$BarcodeProcessModel {
  const factory BarcodeProcessModel({
    @JsonKey(name: "status") required String status,
    @JsonKey(name: "message") required String message,
    @JsonKey(name: "product") BarcodeProduct? product,
    @JsonKey(name: "barcode_weighted") String? barcodeWeighted,
    @JsonKey(name: "scanned_quantity") String? scannedQuantity,
    @JsonKey(name: "barcode") String? barcode,
  }) = _BarcodeProcessModel;

  factory BarcodeProcessModel.fromJson(Map<String, dynamic> json) => _$BarcodeProcessModelFromJson(json);
}

@freezed
class BarcodeProduct with _$BarcodeProduct {
  const factory BarcodeProduct({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "sku") String? sku,
    @JsonKey(name: "barcode") String? barcode,
    @JsonKey(name: "is_weighted") required bool isWeighted,
    @JsonKey(name: "type") required String type,
    @JsonKey(name: "type_label") required String typeLabel,
    @JsonKey(name: "is_active") required bool isActive,
    @JsonKey(name: "retail_selling_price") required double retailSellingPrice,
    @JsonKey(name: "retail_tax_rate") String? retailTaxRate,
    @JsonKey(name: "retail_tax_rate_label") String? retailTaxRateLabel,
    @JsonKey(name: "retail_tax_rate_value") String? retailTaxRateValue,
    @JsonKey(name: "retail_currency") required String retailCurrency,
    @JsonKey(name: "retail_currency_label") required String retailCurrencyLabel,
    @JsonKey(name: "unit_code") String? unitCode,
    @JsonKey(name: "unit_code_label") String? unitCodeLabel,
    @JsonKey(name: "stock_quantity") double? stockQuantity,
    @JsonKey(name: "variations") List<dynamic>? variations,
  }) = _BarcodeProduct;

  factory BarcodeProduct.fromJson(Map<String, dynamic> json) => _$BarcodeProductFromJson(json);
}

