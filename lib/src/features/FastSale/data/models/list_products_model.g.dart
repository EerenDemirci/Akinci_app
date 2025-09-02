// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_products_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ListProductsModelImpl _$$ListProductsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ListProductsModelImpl(
      id: (json['id'] as num).toInt(),
      companyId: (json['company_id'] as num).toInt(),
      name: json['name'] as String,
      sku: json['sku'] as String?,
      barcode: json['barcode'] as String?,
      description: json['description'],
      isWeighted: json['is_weighted'] as bool,
      type: json['type'] == null
          ? null
          : Type.fromJson(json['type'] as Map<String, dynamic>),
      isActive: json['is_active'] as bool,
      gtipCode: json['gtip_code'],
      shelfNumber: json['shelf_number'],
      origin: json['origin'],
      criticalStockLevel: json['critical_stock_level'] as String?,
      accountBuyingPrice: (json['account_buying_price'] as num?)?.toInt(),
      accountSellingPrice: (json['account_selling_price'] as num?)?.toInt(),
      accountTaxRate: json['account_tax_rate'] == null
          ? null
          : TaxRate.fromJson(json['account_tax_rate'] as Map<String, dynamic>),
      accountCurrency: json['account_currency'] == null
          ? null
          : Currency.fromJson(json['account_currency'] as Map<String, dynamic>),
      retailBuyingPrice: (json['retail_buying_price'] as num?)?.toInt(),
      retailSellingPrice: (json['retail_selling_price'] as num?)?.toInt(),
      retailTaxRate: json['retail_tax_rate'] == null
          ? null
          : TaxRate.fromJson(json['retail_tax_rate'] as Map<String, dynamic>),
      retailCurrency: json['retail_currency'] == null
          ? null
          : Currency.fromJson(json['retail_currency'] as Map<String, dynamic>),
      unitCode: json['unit_code'] == null
          ? null
          : Type.fromJson(json['unit_code'] as Map<String, dynamic>),
      stockQuantity: (json['stock_quantity'] as num?)?.toInt(),
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
      status: json['status'] == null
          ? null
          : Status.fromJson(json['status'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ListProductsModelImplToJson(
        _$ListProductsModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'company_id': instance.companyId,
      'name': instance.name,
      'sku': instance.sku,
      'barcode': instance.barcode,
      'description': instance.description,
      'is_weighted': instance.isWeighted,
      'type': instance.type,
      'is_active': instance.isActive,
      'gtip_code': instance.gtipCode,
      'shelf_number': instance.shelfNumber,
      'origin': instance.origin,
      'critical_stock_level': instance.criticalStockLevel,
      'account_buying_price': instance.accountBuyingPrice,
      'account_selling_price': instance.accountSellingPrice,
      'account_tax_rate': instance.accountTaxRate,
      'account_currency': instance.accountCurrency,
      'retail_buying_price': instance.retailBuyingPrice,
      'retail_selling_price': instance.retailSellingPrice,
      'retail_tax_rate': instance.retailTaxRate,
      'retail_currency': instance.retailCurrency,
      'unit_code': instance.unitCode,
      'stock_quantity': instance.stockQuantity,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
      'status': instance.status,
    };

_$CurrencyImpl _$$CurrencyImplFromJson(Map<String, dynamic> json) =>
    _$CurrencyImpl(
      value: json['value'] as String?,
      label: json['label'] as String?,
      symbol: json['symbol'] as String?,
    );

Map<String, dynamic> _$$CurrencyImplToJson(_$CurrencyImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'label': instance.label,
      'symbol': instance.symbol,
    };

_$TaxRateImpl _$$TaxRateImplFromJson(Map<String, dynamic> json) =>
    _$TaxRateImpl(
      value: json['value'] as String?,
      label: json['label'] as String?,
      percentage: (json['percentage'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$TaxRateImplToJson(_$TaxRateImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'label': instance.label,
      'percentage': instance.percentage,
    };

_$StatusImpl _$$StatusImplFromJson(Map<String, dynamic> json) => _$StatusImpl(
      value: json['value'] as String?,
      label: json['label'] as String?,
      color: json['color'] as String?,
    );

Map<String, dynamic> _$$StatusImplToJson(_$StatusImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'label': instance.label,
      'color': instance.color,
    };

_$TypeImpl _$$TypeImplFromJson(Map<String, dynamic> json) => _$TypeImpl(
      value: json['value'] as String?,
      label: json['label'] as String?,
    );

Map<String, dynamic> _$$TypeImplToJson(_$TypeImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'label': instance.label,
    };

_$MetaImpl _$$MetaImplFromJson(Map<String, dynamic> json) => _$MetaImpl(
      searchableColumns: (json['searchableColumns'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      sortableColumns: (json['sortableColumns'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      filters: json['filters'] as List<dynamic>,
      availableFilters: (json['availableFilters'] as List<dynamic>?)
          ?.map((e) => AvailableFilter.fromJson(e as Map<String, dynamic>))
          .toList(),
      exportables: json['exportables'] as List<dynamic>?,
      aggregations: json['aggregations'],
      scoutEnabled: json['scoutEnabled'] as bool,
      currentPage: (json['current_page'] as num?)?.toInt(),
      lastPage: (json['last_page'] as num?)?.toInt(),
      total: (json['total'] as num?)?.toInt(),
      perPage: (json['per_page'] as num?)?.toInt(),
      from: (json['from'] as num?)?.toInt(),
      to: (json['to'] as num?)?.toInt(),
      totalPages: (json['total_pages'] as num?)?.toInt(),
      perPageOptions: (json['per_page_options'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      prefix: json['prefix'] as String?,
      debounceDelay: (json['debounceDelay'] as num).toInt(),
    );

Map<String, dynamic> _$$MetaImplToJson(_$MetaImpl instance) =>
    <String, dynamic>{
      'searchableColumns': instance.searchableColumns,
      'sortableColumns': instance.sortableColumns,
      'filters': instance.filters,
      'availableFilters': instance.availableFilters,
      'exportables': instance.exportables,
      'aggregations': instance.aggregations,
      'scoutEnabled': instance.scoutEnabled,
      'current_page': instance.currentPage,
      'last_page': instance.lastPage,
      'total': instance.total,
      'per_page': instance.perPage,
      'from': instance.from,
      'to': instance.to,
      'total_pages': instance.totalPages,
      'per_page_options': instance.perPageOptions,
      'prefix': instance.prefix,
      'debounceDelay': instance.debounceDelay,
    };

_$AvailableFilterImpl _$$AvailableFilterImplFromJson(
        Map<String, dynamic> json) =>
    _$AvailableFilterImpl(
      type: json['type'] as String,
      column: json['column'] as String,
      label: json['label'] as String,
      options: (json['options'] as List<dynamic>)
          .map((e) => Type.fromJson(e as Map<String, dynamic>))
          .toList(),
      availableFilterDefault: json['default'],
      multiple: json['multiple'] as bool,
      placeholder: json['placeholder'] as String,
      selectedValue: json['selectedValue'],
    );

Map<String, dynamic> _$$AvailableFilterImplToJson(
        _$AvailableFilterImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'column': instance.column,
      'label': instance.label,
      'options': instance.options,
      'default': instance.availableFilterDefault,
      'multiple': instance.multiple,
      'placeholder': instance.placeholder,
      'selectedValue': instance.selectedValue,
    };
