// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'barcode_process_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BarcodeProcessModelImpl _$$BarcodeProcessModelImplFromJson(
        Map<String, dynamic> json) =>
    _$BarcodeProcessModelImpl(
      status: json['status'] as String?,
      message: json['message'] as String?,
      product: json['product'] == null
          ? null
          : BarcodeProduct.fromJson(json['product'] as Map<String, dynamic>),
      barcodeWeighted: json['barcode_weighted'] as bool?,
      scannedQuantity: json['scanned_quantity'] as String?,
      barcode: json['barcode'] as String?,
    );

Map<String, dynamic> _$$BarcodeProcessModelImplToJson(
        _$BarcodeProcessModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'product': instance.product,
      'barcode_weighted': instance.barcodeWeighted,
      'scanned_quantity': instance.scannedQuantity,
      'barcode': instance.barcode,
    };

_$BarcodeProductImpl _$$BarcodeProductImplFromJson(Map<String, dynamic> json) =>
    _$BarcodeProductImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      sku: json['sku'] as String?,
      barcode: json['barcode'] as String?,
      isWeighted: json['is_weighted'] as bool,
      type: json['type'] as String,
      typeLabel: json['type_label'] as String,
      isActive: json['is_active'] as bool,
      retailSellingPrice: (json['retail_selling_price'] as num).toDouble(),
      retailTaxRate: json['retail_tax_rate'] as String?,
      retailTaxRateLabel: json['retail_tax_rate_label'] as String?,
      retailTaxRateValue: json['retail_tax_rate_value'] as String?,
      retailCurrency: json['retail_currency'] as String,
      retailCurrencyLabel: json['retail_currency_label'] as String,
      unitCode: json['unit_code'] as String?,
      unitCodeLabel: json['unit_code_label'] as String?,
      stockQuantity: (json['stock_quantity'] as num?)?.toDouble(),
      variations: json['variations'] as List<dynamic>?,
    );

Map<String, dynamic> _$$BarcodeProductImplToJson(
        _$BarcodeProductImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'sku': instance.sku,
      'barcode': instance.barcode,
      'is_weighted': instance.isWeighted,
      'type': instance.type,
      'type_label': instance.typeLabel,
      'is_active': instance.isActive,
      'retail_selling_price': instance.retailSellingPrice,
      'retail_tax_rate': instance.retailTaxRate,
      'retail_tax_rate_label': instance.retailTaxRateLabel,
      'retail_tax_rate_value': instance.retailTaxRateValue,
      'retail_currency': instance.retailCurrency,
      'retail_currency_label': instance.retailCurrencyLabel,
      'unit_code': instance.unitCode,
      'unit_code_label': instance.unitCodeLabel,
      'stock_quantity': instance.stockQuantity,
      'variations': instance.variations,
    };
