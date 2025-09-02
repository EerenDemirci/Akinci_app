// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_products_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ListProductsModel _$ListProductsModelFromJson(Map<String, dynamic> json) {
  return _ListProductsModel.fromJson(json);
}

/// @nodoc
mixin _$ListProductsModel {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "company_id")
  int get companyId => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "sku")
  String? get sku => throw _privateConstructorUsedError;
  @JsonKey(name: "barcode")
  String? get barcode => throw _privateConstructorUsedError;
  @JsonKey(name: "description")
  dynamic get description => throw _privateConstructorUsedError;
  @JsonKey(name: "is_weighted")
  bool get isWeighted => throw _privateConstructorUsedError;
  @JsonKey(name: "type")
  Type? get type => throw _privateConstructorUsedError;
  @JsonKey(name: "is_active")
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: "gtip_code")
  dynamic get gtipCode => throw _privateConstructorUsedError;
  @JsonKey(name: "shelf_number")
  dynamic get shelfNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "origin")
  dynamic get origin => throw _privateConstructorUsedError;
  @JsonKey(name: "critical_stock_level")
  String? get criticalStockLevel => throw _privateConstructorUsedError;
  @JsonKey(name: "account_buying_price")
  int? get accountBuyingPrice => throw _privateConstructorUsedError;
  @JsonKey(name: "account_selling_price")
  int? get accountSellingPrice => throw _privateConstructorUsedError;
  @JsonKey(name: "account_tax_rate")
  TaxRate? get accountTaxRate => throw _privateConstructorUsedError;
  @JsonKey(name: "account_currency")
  Currency? get accountCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: "retail_buying_price")
  int? get retailBuyingPrice => throw _privateConstructorUsedError;
  @JsonKey(name: "retail_selling_price")
  int? get retailSellingPrice => throw _privateConstructorUsedError;
  @JsonKey(name: "retail_tax_rate")
  TaxRate? get retailTaxRate => throw _privateConstructorUsedError;
  @JsonKey(name: "retail_currency")
  Currency? get retailCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: "unit_code")
  Type? get unitCode => throw _privateConstructorUsedError;
  @JsonKey(name: "stock_quantity")
  int? get stockQuantity => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  DateTime? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "status")
  Status? get status => throw _privateConstructorUsedError;

  /// Serializes this ListProductsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListProductsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListProductsModelCopyWith<ListProductsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListProductsModelCopyWith<$Res> {
  factory $ListProductsModelCopyWith(
          ListProductsModel value, $Res Function(ListProductsModel) then) =
      _$ListProductsModelCopyWithImpl<$Res, ListProductsModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "company_id") int companyId,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "sku") String? sku,
      @JsonKey(name: "barcode") String? barcode,
      @JsonKey(name: "description") dynamic description,
      @JsonKey(name: "is_weighted") bool isWeighted,
      @JsonKey(name: "type") Type? type,
      @JsonKey(name: "is_active") bool isActive,
      @JsonKey(name: "gtip_code") dynamic gtipCode,
      @JsonKey(name: "shelf_number") dynamic shelfNumber,
      @JsonKey(name: "origin") dynamic origin,
      @JsonKey(name: "critical_stock_level") String? criticalStockLevel,
      @JsonKey(name: "account_buying_price") int? accountBuyingPrice,
      @JsonKey(name: "account_selling_price") int? accountSellingPrice,
      @JsonKey(name: "account_tax_rate") TaxRate? accountTaxRate,
      @JsonKey(name: "account_currency") Currency? accountCurrency,
      @JsonKey(name: "retail_buying_price") int? retailBuyingPrice,
      @JsonKey(name: "retail_selling_price") int? retailSellingPrice,
      @JsonKey(name: "retail_tax_rate") TaxRate? retailTaxRate,
      @JsonKey(name: "retail_currency") Currency? retailCurrency,
      @JsonKey(name: "unit_code") Type? unitCode,
      @JsonKey(name: "stock_quantity") int? stockQuantity,
      @JsonKey(name: "created_at") DateTime? createdAt,
      @JsonKey(name: "updated_at") DateTime? updatedAt,
      @JsonKey(name: "status") Status? status});

  $TypeCopyWith<$Res>? get type;
  $TaxRateCopyWith<$Res>? get accountTaxRate;
  $CurrencyCopyWith<$Res>? get accountCurrency;
  $TaxRateCopyWith<$Res>? get retailTaxRate;
  $CurrencyCopyWith<$Res>? get retailCurrency;
  $TypeCopyWith<$Res>? get unitCode;
  $StatusCopyWith<$Res>? get status;
}

/// @nodoc
class _$ListProductsModelCopyWithImpl<$Res, $Val extends ListProductsModel>
    implements $ListProductsModelCopyWith<$Res> {
  _$ListProductsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListProductsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? companyId = null,
    Object? name = null,
    Object? sku = freezed,
    Object? barcode = freezed,
    Object? description = freezed,
    Object? isWeighted = null,
    Object? type = freezed,
    Object? isActive = null,
    Object? gtipCode = freezed,
    Object? shelfNumber = freezed,
    Object? origin = freezed,
    Object? criticalStockLevel = freezed,
    Object? accountBuyingPrice = freezed,
    Object? accountSellingPrice = freezed,
    Object? accountTaxRate = freezed,
    Object? accountCurrency = freezed,
    Object? retailBuyingPrice = freezed,
    Object? retailSellingPrice = freezed,
    Object? retailTaxRate = freezed,
    Object? retailCurrency = freezed,
    Object? unitCode = freezed,
    Object? stockQuantity = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? status = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      companyId: null == companyId
          ? _value.companyId
          : companyId // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      sku: freezed == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String?,
      barcode: freezed == barcode
          ? _value.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isWeighted: null == isWeighted
          ? _value.isWeighted
          : isWeighted // ignore: cast_nullable_to_non_nullable
              as bool,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as Type?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      gtipCode: freezed == gtipCode
          ? _value.gtipCode
          : gtipCode // ignore: cast_nullable_to_non_nullable
              as dynamic,
      shelfNumber: freezed == shelfNumber
          ? _value.shelfNumber
          : shelfNumber // ignore: cast_nullable_to_non_nullable
              as dynamic,
      origin: freezed == origin
          ? _value.origin
          : origin // ignore: cast_nullable_to_non_nullable
              as dynamic,
      criticalStockLevel: freezed == criticalStockLevel
          ? _value.criticalStockLevel
          : criticalStockLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      accountBuyingPrice: freezed == accountBuyingPrice
          ? _value.accountBuyingPrice
          : accountBuyingPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      accountSellingPrice: freezed == accountSellingPrice
          ? _value.accountSellingPrice
          : accountSellingPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      accountTaxRate: freezed == accountTaxRate
          ? _value.accountTaxRate
          : accountTaxRate // ignore: cast_nullable_to_non_nullable
              as TaxRate?,
      accountCurrency: freezed == accountCurrency
          ? _value.accountCurrency
          : accountCurrency // ignore: cast_nullable_to_non_nullable
              as Currency?,
      retailBuyingPrice: freezed == retailBuyingPrice
          ? _value.retailBuyingPrice
          : retailBuyingPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      retailSellingPrice: freezed == retailSellingPrice
          ? _value.retailSellingPrice
          : retailSellingPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      retailTaxRate: freezed == retailTaxRate
          ? _value.retailTaxRate
          : retailTaxRate // ignore: cast_nullable_to_non_nullable
              as TaxRate?,
      retailCurrency: freezed == retailCurrency
          ? _value.retailCurrency
          : retailCurrency // ignore: cast_nullable_to_non_nullable
              as Currency?,
      unitCode: freezed == unitCode
          ? _value.unitCode
          : unitCode // ignore: cast_nullable_to_non_nullable
              as Type?,
      stockQuantity: freezed == stockQuantity
          ? _value.stockQuantity
          : stockQuantity // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as Status?,
    ) as $Val);
  }

  /// Create a copy of ListProductsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TypeCopyWith<$Res>? get type {
    if (_value.type == null) {
      return null;
    }

    return $TypeCopyWith<$Res>(_value.type!, (value) {
      return _then(_value.copyWith(type: value) as $Val);
    });
  }

  /// Create a copy of ListProductsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaxRateCopyWith<$Res>? get accountTaxRate {
    if (_value.accountTaxRate == null) {
      return null;
    }

    return $TaxRateCopyWith<$Res>(_value.accountTaxRate!, (value) {
      return _then(_value.copyWith(accountTaxRate: value) as $Val);
    });
  }

  /// Create a copy of ListProductsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CurrencyCopyWith<$Res>? get accountCurrency {
    if (_value.accountCurrency == null) {
      return null;
    }

    return $CurrencyCopyWith<$Res>(_value.accountCurrency!, (value) {
      return _then(_value.copyWith(accountCurrency: value) as $Val);
    });
  }

  /// Create a copy of ListProductsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TaxRateCopyWith<$Res>? get retailTaxRate {
    if (_value.retailTaxRate == null) {
      return null;
    }

    return $TaxRateCopyWith<$Res>(_value.retailTaxRate!, (value) {
      return _then(_value.copyWith(retailTaxRate: value) as $Val);
    });
  }

  /// Create a copy of ListProductsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CurrencyCopyWith<$Res>? get retailCurrency {
    if (_value.retailCurrency == null) {
      return null;
    }

    return $CurrencyCopyWith<$Res>(_value.retailCurrency!, (value) {
      return _then(_value.copyWith(retailCurrency: value) as $Val);
    });
  }

  /// Create a copy of ListProductsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TypeCopyWith<$Res>? get unitCode {
    if (_value.unitCode == null) {
      return null;
    }

    return $TypeCopyWith<$Res>(_value.unitCode!, (value) {
      return _then(_value.copyWith(unitCode: value) as $Val);
    });
  }

  /// Create a copy of ListProductsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StatusCopyWith<$Res>? get status {
    if (_value.status == null) {
      return null;
    }

    return $StatusCopyWith<$Res>(_value.status!, (value) {
      return _then(_value.copyWith(status: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ListProductsModelImplCopyWith<$Res>
    implements $ListProductsModelCopyWith<$Res> {
  factory _$$ListProductsModelImplCopyWith(_$ListProductsModelImpl value,
          $Res Function(_$ListProductsModelImpl) then) =
      __$$ListProductsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "company_id") int companyId,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "sku") String? sku,
      @JsonKey(name: "barcode") String? barcode,
      @JsonKey(name: "description") dynamic description,
      @JsonKey(name: "is_weighted") bool isWeighted,
      @JsonKey(name: "type") Type? type,
      @JsonKey(name: "is_active") bool isActive,
      @JsonKey(name: "gtip_code") dynamic gtipCode,
      @JsonKey(name: "shelf_number") dynamic shelfNumber,
      @JsonKey(name: "origin") dynamic origin,
      @JsonKey(name: "critical_stock_level") String? criticalStockLevel,
      @JsonKey(name: "account_buying_price") int? accountBuyingPrice,
      @JsonKey(name: "account_selling_price") int? accountSellingPrice,
      @JsonKey(name: "account_tax_rate") TaxRate? accountTaxRate,
      @JsonKey(name: "account_currency") Currency? accountCurrency,
      @JsonKey(name: "retail_buying_price") int? retailBuyingPrice,
      @JsonKey(name: "retail_selling_price") int? retailSellingPrice,
      @JsonKey(name: "retail_tax_rate") TaxRate? retailTaxRate,
      @JsonKey(name: "retail_currency") Currency? retailCurrency,
      @JsonKey(name: "unit_code") Type? unitCode,
      @JsonKey(name: "stock_quantity") int? stockQuantity,
      @JsonKey(name: "created_at") DateTime? createdAt,
      @JsonKey(name: "updated_at") DateTime? updatedAt,
      @JsonKey(name: "status") Status? status});

  @override
  $TypeCopyWith<$Res>? get type;
  @override
  $TaxRateCopyWith<$Res>? get accountTaxRate;
  @override
  $CurrencyCopyWith<$Res>? get accountCurrency;
  @override
  $TaxRateCopyWith<$Res>? get retailTaxRate;
  @override
  $CurrencyCopyWith<$Res>? get retailCurrency;
  @override
  $TypeCopyWith<$Res>? get unitCode;
  @override
  $StatusCopyWith<$Res>? get status;
}

/// @nodoc
class __$$ListProductsModelImplCopyWithImpl<$Res>
    extends _$ListProductsModelCopyWithImpl<$Res, _$ListProductsModelImpl>
    implements _$$ListProductsModelImplCopyWith<$Res> {
  __$$ListProductsModelImplCopyWithImpl(_$ListProductsModelImpl _value,
      $Res Function(_$ListProductsModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListProductsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? companyId = null,
    Object? name = null,
    Object? sku = freezed,
    Object? barcode = freezed,
    Object? description = freezed,
    Object? isWeighted = null,
    Object? type = freezed,
    Object? isActive = null,
    Object? gtipCode = freezed,
    Object? shelfNumber = freezed,
    Object? origin = freezed,
    Object? criticalStockLevel = freezed,
    Object? accountBuyingPrice = freezed,
    Object? accountSellingPrice = freezed,
    Object? accountTaxRate = freezed,
    Object? accountCurrency = freezed,
    Object? retailBuyingPrice = freezed,
    Object? retailSellingPrice = freezed,
    Object? retailTaxRate = freezed,
    Object? retailCurrency = freezed,
    Object? unitCode = freezed,
    Object? stockQuantity = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? status = freezed,
  }) {
    return _then(_$ListProductsModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      companyId: null == companyId
          ? _value.companyId
          : companyId // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      sku: freezed == sku
          ? _value.sku
          : sku // ignore: cast_nullable_to_non_nullable
              as String?,
      barcode: freezed == barcode
          ? _value.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isWeighted: null == isWeighted
          ? _value.isWeighted
          : isWeighted // ignore: cast_nullable_to_non_nullable
              as bool,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as Type?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      gtipCode: freezed == gtipCode
          ? _value.gtipCode
          : gtipCode // ignore: cast_nullable_to_non_nullable
              as dynamic,
      shelfNumber: freezed == shelfNumber
          ? _value.shelfNumber
          : shelfNumber // ignore: cast_nullable_to_non_nullable
              as dynamic,
      origin: freezed == origin
          ? _value.origin
          : origin // ignore: cast_nullable_to_non_nullable
              as dynamic,
      criticalStockLevel: freezed == criticalStockLevel
          ? _value.criticalStockLevel
          : criticalStockLevel // ignore: cast_nullable_to_non_nullable
              as String?,
      accountBuyingPrice: freezed == accountBuyingPrice
          ? _value.accountBuyingPrice
          : accountBuyingPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      accountSellingPrice: freezed == accountSellingPrice
          ? _value.accountSellingPrice
          : accountSellingPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      accountTaxRate: freezed == accountTaxRate
          ? _value.accountTaxRate
          : accountTaxRate // ignore: cast_nullable_to_non_nullable
              as TaxRate?,
      accountCurrency: freezed == accountCurrency
          ? _value.accountCurrency
          : accountCurrency // ignore: cast_nullable_to_non_nullable
              as Currency?,
      retailBuyingPrice: freezed == retailBuyingPrice
          ? _value.retailBuyingPrice
          : retailBuyingPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      retailSellingPrice: freezed == retailSellingPrice
          ? _value.retailSellingPrice
          : retailSellingPrice // ignore: cast_nullable_to_non_nullable
              as int?,
      retailTaxRate: freezed == retailTaxRate
          ? _value.retailTaxRate
          : retailTaxRate // ignore: cast_nullable_to_non_nullable
              as TaxRate?,
      retailCurrency: freezed == retailCurrency
          ? _value.retailCurrency
          : retailCurrency // ignore: cast_nullable_to_non_nullable
              as Currency?,
      unitCode: freezed == unitCode
          ? _value.unitCode
          : unitCode // ignore: cast_nullable_to_non_nullable
              as Type?,
      stockQuantity: freezed == stockQuantity
          ? _value.stockQuantity
          : stockQuantity // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as Status?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListProductsModelImpl implements _ListProductsModel {
  const _$ListProductsModelImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "company_id") required this.companyId,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "sku") required this.sku,
      @JsonKey(name: "barcode") required this.barcode,
      @JsonKey(name: "description") required this.description,
      @JsonKey(name: "is_weighted") required this.isWeighted,
      @JsonKey(name: "type") required this.type,
      @JsonKey(name: "is_active") required this.isActive,
      @JsonKey(name: "gtip_code") required this.gtipCode,
      @JsonKey(name: "shelf_number") required this.shelfNumber,
      @JsonKey(name: "origin") required this.origin,
      @JsonKey(name: "critical_stock_level") required this.criticalStockLevel,
      @JsonKey(name: "account_buying_price") required this.accountBuyingPrice,
      @JsonKey(name: "account_selling_price") required this.accountSellingPrice,
      @JsonKey(name: "account_tax_rate") required this.accountTaxRate,
      @JsonKey(name: "account_currency") required this.accountCurrency,
      @JsonKey(name: "retail_buying_price") required this.retailBuyingPrice,
      @JsonKey(name: "retail_selling_price") required this.retailSellingPrice,
      @JsonKey(name: "retail_tax_rate") required this.retailTaxRate,
      @JsonKey(name: "retail_currency") required this.retailCurrency,
      @JsonKey(name: "unit_code") required this.unitCode,
      @JsonKey(name: "stock_quantity") required this.stockQuantity,
      @JsonKey(name: "created_at") required this.createdAt,
      @JsonKey(name: "updated_at") required this.updatedAt,
      @JsonKey(name: "status") required this.status});

  factory _$ListProductsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListProductsModelImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "company_id")
  final int companyId;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "sku")
  final String? sku;
  @override
  @JsonKey(name: "barcode")
  final String? barcode;
  @override
  @JsonKey(name: "description")
  final dynamic description;
  @override
  @JsonKey(name: "is_weighted")
  final bool isWeighted;
  @override
  @JsonKey(name: "type")
  final Type? type;
  @override
  @JsonKey(name: "is_active")
  final bool isActive;
  @override
  @JsonKey(name: "gtip_code")
  final dynamic gtipCode;
  @override
  @JsonKey(name: "shelf_number")
  final dynamic shelfNumber;
  @override
  @JsonKey(name: "origin")
  final dynamic origin;
  @override
  @JsonKey(name: "critical_stock_level")
  final String? criticalStockLevel;
  @override
  @JsonKey(name: "account_buying_price")
  final int? accountBuyingPrice;
  @override
  @JsonKey(name: "account_selling_price")
  final int? accountSellingPrice;
  @override
  @JsonKey(name: "account_tax_rate")
  final TaxRate? accountTaxRate;
  @override
  @JsonKey(name: "account_currency")
  final Currency? accountCurrency;
  @override
  @JsonKey(name: "retail_buying_price")
  final int? retailBuyingPrice;
  @override
  @JsonKey(name: "retail_selling_price")
  final int? retailSellingPrice;
  @override
  @JsonKey(name: "retail_tax_rate")
  final TaxRate? retailTaxRate;
  @override
  @JsonKey(name: "retail_currency")
  final Currency? retailCurrency;
  @override
  @JsonKey(name: "unit_code")
  final Type? unitCode;
  @override
  @JsonKey(name: "stock_quantity")
  final int? stockQuantity;
  @override
  @JsonKey(name: "created_at")
  final DateTime? createdAt;
  @override
  @JsonKey(name: "updated_at")
  final DateTime? updatedAt;
  @override
  @JsonKey(name: "status")
  final Status? status;

  @override
  String toString() {
    return 'ListProductsModel(id: $id, companyId: $companyId, name: $name, sku: $sku, barcode: $barcode, description: $description, isWeighted: $isWeighted, type: $type, isActive: $isActive, gtipCode: $gtipCode, shelfNumber: $shelfNumber, origin: $origin, criticalStockLevel: $criticalStockLevel, accountBuyingPrice: $accountBuyingPrice, accountSellingPrice: $accountSellingPrice, accountTaxRate: $accountTaxRate, accountCurrency: $accountCurrency, retailBuyingPrice: $retailBuyingPrice, retailSellingPrice: $retailSellingPrice, retailTaxRate: $retailTaxRate, retailCurrency: $retailCurrency, unitCode: $unitCode, stockQuantity: $stockQuantity, createdAt: $createdAt, updatedAt: $updatedAt, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListProductsModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.companyId, companyId) ||
                other.companyId == companyId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            const DeepCollectionEquality()
                .equals(other.description, description) &&
            (identical(other.isWeighted, isWeighted) ||
                other.isWeighted == isWeighted) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            const DeepCollectionEquality().equals(other.gtipCode, gtipCode) &&
            const DeepCollectionEquality()
                .equals(other.shelfNumber, shelfNumber) &&
            const DeepCollectionEquality().equals(other.origin, origin) &&
            (identical(other.criticalStockLevel, criticalStockLevel) ||
                other.criticalStockLevel == criticalStockLevel) &&
            (identical(other.accountBuyingPrice, accountBuyingPrice) ||
                other.accountBuyingPrice == accountBuyingPrice) &&
            (identical(other.accountSellingPrice, accountSellingPrice) ||
                other.accountSellingPrice == accountSellingPrice) &&
            (identical(other.accountTaxRate, accountTaxRate) ||
                other.accountTaxRate == accountTaxRate) &&
            (identical(other.accountCurrency, accountCurrency) ||
                other.accountCurrency == accountCurrency) &&
            (identical(other.retailBuyingPrice, retailBuyingPrice) ||
                other.retailBuyingPrice == retailBuyingPrice) &&
            (identical(other.retailSellingPrice, retailSellingPrice) ||
                other.retailSellingPrice == retailSellingPrice) &&
            (identical(other.retailTaxRate, retailTaxRate) ||
                other.retailTaxRate == retailTaxRate) &&
            (identical(other.retailCurrency, retailCurrency) ||
                other.retailCurrency == retailCurrency) &&
            (identical(other.unitCode, unitCode) ||
                other.unitCode == unitCode) &&
            (identical(other.stockQuantity, stockQuantity) ||
                other.stockQuantity == stockQuantity) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.status, status) || other.status == status));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        companyId,
        name,
        sku,
        barcode,
        const DeepCollectionEquality().hash(description),
        isWeighted,
        type,
        isActive,
        const DeepCollectionEquality().hash(gtipCode),
        const DeepCollectionEquality().hash(shelfNumber),
        const DeepCollectionEquality().hash(origin),
        criticalStockLevel,
        accountBuyingPrice,
        accountSellingPrice,
        accountTaxRate,
        accountCurrency,
        retailBuyingPrice,
        retailSellingPrice,
        retailTaxRate,
        retailCurrency,
        unitCode,
        stockQuantity,
        createdAt,
        updatedAt,
        status
      ]);

  /// Create a copy of ListProductsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListProductsModelImplCopyWith<_$ListProductsModelImpl> get copyWith =>
      __$$ListProductsModelImplCopyWithImpl<_$ListProductsModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListProductsModelImplToJson(
      this,
    );
  }
}

abstract class _ListProductsModel implements ListProductsModel {
  const factory _ListProductsModel(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "company_id") required final int companyId,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "sku") required final String? sku,
      @JsonKey(name: "barcode") required final String? barcode,
      @JsonKey(name: "description") required final dynamic description,
      @JsonKey(name: "is_weighted") required final bool isWeighted,
      @JsonKey(name: "type") required final Type? type,
      @JsonKey(name: "is_active") required final bool isActive,
      @JsonKey(name: "gtip_code") required final dynamic gtipCode,
      @JsonKey(name: "shelf_number") required final dynamic shelfNumber,
      @JsonKey(name: "origin") required final dynamic origin,
      @JsonKey(name: "critical_stock_level")
      required final String? criticalStockLevel,
      @JsonKey(name: "account_buying_price")
      required final int? accountBuyingPrice,
      @JsonKey(name: "account_selling_price")
      required final int? accountSellingPrice,
      @JsonKey(name: "account_tax_rate") required final TaxRate? accountTaxRate,
      @JsonKey(name: "account_currency")
      required final Currency? accountCurrency,
      @JsonKey(name: "retail_buying_price")
      required final int? retailBuyingPrice,
      @JsonKey(name: "retail_selling_price")
      required final int? retailSellingPrice,
      @JsonKey(name: "retail_tax_rate") required final TaxRate? retailTaxRate,
      @JsonKey(name: "retail_currency") required final Currency? retailCurrency,
      @JsonKey(name: "unit_code") required final Type? unitCode,
      @JsonKey(name: "stock_quantity") required final int? stockQuantity,
      @JsonKey(name: "created_at") required final DateTime? createdAt,
      @JsonKey(name: "updated_at") required final DateTime? updatedAt,
      @JsonKey(name: "status")
      required final Status? status}) = _$ListProductsModelImpl;

  factory _ListProductsModel.fromJson(Map<String, dynamic> json) =
      _$ListProductsModelImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "company_id")
  int get companyId;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "sku")
  String? get sku;
  @override
  @JsonKey(name: "barcode")
  String? get barcode;
  @override
  @JsonKey(name: "description")
  dynamic get description;
  @override
  @JsonKey(name: "is_weighted")
  bool get isWeighted;
  @override
  @JsonKey(name: "type")
  Type? get type;
  @override
  @JsonKey(name: "is_active")
  bool get isActive;
  @override
  @JsonKey(name: "gtip_code")
  dynamic get gtipCode;
  @override
  @JsonKey(name: "shelf_number")
  dynamic get shelfNumber;
  @override
  @JsonKey(name: "origin")
  dynamic get origin;
  @override
  @JsonKey(name: "critical_stock_level")
  String? get criticalStockLevel;
  @override
  @JsonKey(name: "account_buying_price")
  int? get accountBuyingPrice;
  @override
  @JsonKey(name: "account_selling_price")
  int? get accountSellingPrice;
  @override
  @JsonKey(name: "account_tax_rate")
  TaxRate? get accountTaxRate;
  @override
  @JsonKey(name: "account_currency")
  Currency? get accountCurrency;
  @override
  @JsonKey(name: "retail_buying_price")
  int? get retailBuyingPrice;
  @override
  @JsonKey(name: "retail_selling_price")
  int? get retailSellingPrice;
  @override
  @JsonKey(name: "retail_tax_rate")
  TaxRate? get retailTaxRate;
  @override
  @JsonKey(name: "retail_currency")
  Currency? get retailCurrency;
  @override
  @JsonKey(name: "unit_code")
  Type? get unitCode;
  @override
  @JsonKey(name: "stock_quantity")
  int? get stockQuantity;
  @override
  @JsonKey(name: "created_at")
  DateTime? get createdAt;
  @override
  @JsonKey(name: "updated_at")
  DateTime? get updatedAt;
  @override
  @JsonKey(name: "status")
  Status? get status;

  /// Create a copy of ListProductsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListProductsModelImplCopyWith<_$ListProductsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Currency _$CurrencyFromJson(Map<String, dynamic> json) {
  return _Currency.fromJson(json);
}

/// @nodoc
mixin _$Currency {
  @JsonKey(name: "value")
  String? get value => throw _privateConstructorUsedError;
  @JsonKey(name: "label")
  String? get label => throw _privateConstructorUsedError;
  @JsonKey(name: "symbol")
  String? get symbol => throw _privateConstructorUsedError;

  /// Serializes this Currency to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Currency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CurrencyCopyWith<Currency> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CurrencyCopyWith<$Res> {
  factory $CurrencyCopyWith(Currency value, $Res Function(Currency) then) =
      _$CurrencyCopyWithImpl<$Res, Currency>;
  @useResult
  $Res call(
      {@JsonKey(name: "value") String? value,
      @JsonKey(name: "label") String? label,
      @JsonKey(name: "symbol") String? symbol});
}

/// @nodoc
class _$CurrencyCopyWithImpl<$Res, $Val extends Currency>
    implements $CurrencyCopyWith<$Res> {
  _$CurrencyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Currency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = freezed,
    Object? label = freezed,
    Object? symbol = freezed,
  }) {
    return _then(_value.copyWith(
      value: freezed == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String?,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
      symbol: freezed == symbol
          ? _value.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CurrencyImplCopyWith<$Res>
    implements $CurrencyCopyWith<$Res> {
  factory _$$CurrencyImplCopyWith(
          _$CurrencyImpl value, $Res Function(_$CurrencyImpl) then) =
      __$$CurrencyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "value") String? value,
      @JsonKey(name: "label") String? label,
      @JsonKey(name: "symbol") String? symbol});
}

/// @nodoc
class __$$CurrencyImplCopyWithImpl<$Res>
    extends _$CurrencyCopyWithImpl<$Res, _$CurrencyImpl>
    implements _$$CurrencyImplCopyWith<$Res> {
  __$$CurrencyImplCopyWithImpl(
      _$CurrencyImpl _value, $Res Function(_$CurrencyImpl) _then)
      : super(_value, _then);

  /// Create a copy of Currency
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = freezed,
    Object? label = freezed,
    Object? symbol = freezed,
  }) {
    return _then(_$CurrencyImpl(
      value: freezed == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String?,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
      symbol: freezed == symbol
          ? _value.symbol
          : symbol // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CurrencyImpl implements _Currency {
  const _$CurrencyImpl(
      {@JsonKey(name: "value") required this.value,
      @JsonKey(name: "label") required this.label,
      @JsonKey(name: "symbol") required this.symbol});

  factory _$CurrencyImpl.fromJson(Map<String, dynamic> json) =>
      _$$CurrencyImplFromJson(json);

  @override
  @JsonKey(name: "value")
  final String? value;
  @override
  @JsonKey(name: "label")
  final String? label;
  @override
  @JsonKey(name: "symbol")
  final String? symbol;

  @override
  String toString() {
    return 'Currency(value: $value, label: $label, symbol: $symbol)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CurrencyImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.symbol, symbol) || other.symbol == symbol));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, label, symbol);

  /// Create a copy of Currency
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CurrencyImplCopyWith<_$CurrencyImpl> get copyWith =>
      __$$CurrencyImplCopyWithImpl<_$CurrencyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CurrencyImplToJson(
      this,
    );
  }
}

abstract class _Currency implements Currency {
  const factory _Currency(
      {@JsonKey(name: "value") required final String? value,
      @JsonKey(name: "label") required final String? label,
      @JsonKey(name: "symbol") required final String? symbol}) = _$CurrencyImpl;

  factory _Currency.fromJson(Map<String, dynamic> json) =
      _$CurrencyImpl.fromJson;

  @override
  @JsonKey(name: "value")
  String? get value;
  @override
  @JsonKey(name: "label")
  String? get label;
  @override
  @JsonKey(name: "symbol")
  String? get symbol;

  /// Create a copy of Currency
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CurrencyImplCopyWith<_$CurrencyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TaxRate _$TaxRateFromJson(Map<String, dynamic> json) {
  return _TaxRate.fromJson(json);
}

/// @nodoc
mixin _$TaxRate {
  @JsonKey(name: "value")
  String? get value => throw _privateConstructorUsedError;
  @JsonKey(name: "label")
  String? get label => throw _privateConstructorUsedError;
  @JsonKey(name: "percentage")
  int? get percentage => throw _privateConstructorUsedError;

  /// Serializes this TaxRate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TaxRate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TaxRateCopyWith<TaxRate> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaxRateCopyWith<$Res> {
  factory $TaxRateCopyWith(TaxRate value, $Res Function(TaxRate) then) =
      _$TaxRateCopyWithImpl<$Res, TaxRate>;
  @useResult
  $Res call(
      {@JsonKey(name: "value") String? value,
      @JsonKey(name: "label") String? label,
      @JsonKey(name: "percentage") int? percentage});
}

/// @nodoc
class _$TaxRateCopyWithImpl<$Res, $Val extends TaxRate>
    implements $TaxRateCopyWith<$Res> {
  _$TaxRateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TaxRate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = freezed,
    Object? label = freezed,
    Object? percentage = freezed,
  }) {
    return _then(_value.copyWith(
      value: freezed == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String?,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
      percentage: freezed == percentage
          ? _value.percentage
          : percentage // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TaxRateImplCopyWith<$Res> implements $TaxRateCopyWith<$Res> {
  factory _$$TaxRateImplCopyWith(
          _$TaxRateImpl value, $Res Function(_$TaxRateImpl) then) =
      __$$TaxRateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "value") String? value,
      @JsonKey(name: "label") String? label,
      @JsonKey(name: "percentage") int? percentage});
}

/// @nodoc
class __$$TaxRateImplCopyWithImpl<$Res>
    extends _$TaxRateCopyWithImpl<$Res, _$TaxRateImpl>
    implements _$$TaxRateImplCopyWith<$Res> {
  __$$TaxRateImplCopyWithImpl(
      _$TaxRateImpl _value, $Res Function(_$TaxRateImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaxRate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = freezed,
    Object? label = freezed,
    Object? percentage = freezed,
  }) {
    return _then(_$TaxRateImpl(
      value: freezed == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String?,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
      percentage: freezed == percentage
          ? _value.percentage
          : percentage // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TaxRateImpl implements _TaxRate {
  const _$TaxRateImpl(
      {@JsonKey(name: "value") required this.value,
      @JsonKey(name: "label") required this.label,
      @JsonKey(name: "percentage") required this.percentage});

  factory _$TaxRateImpl.fromJson(Map<String, dynamic> json) =>
      _$$TaxRateImplFromJson(json);

  @override
  @JsonKey(name: "value")
  final String? value;
  @override
  @JsonKey(name: "label")
  final String? label;
  @override
  @JsonKey(name: "percentage")
  final int? percentage;

  @override
  String toString() {
    return 'TaxRate(value: $value, label: $label, percentage: $percentage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaxRateImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.percentage, percentage) ||
                other.percentage == percentage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, label, percentage);

  /// Create a copy of TaxRate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaxRateImplCopyWith<_$TaxRateImpl> get copyWith =>
      __$$TaxRateImplCopyWithImpl<_$TaxRateImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TaxRateImplToJson(
      this,
    );
  }
}

abstract class _TaxRate implements TaxRate {
  const factory _TaxRate(
          {@JsonKey(name: "value") required final String? value,
          @JsonKey(name: "label") required final String? label,
          @JsonKey(name: "percentage") required final int? percentage}) =
      _$TaxRateImpl;

  factory _TaxRate.fromJson(Map<String, dynamic> json) = _$TaxRateImpl.fromJson;

  @override
  @JsonKey(name: "value")
  String? get value;
  @override
  @JsonKey(name: "label")
  String? get label;
  @override
  @JsonKey(name: "percentage")
  int? get percentage;

  /// Create a copy of TaxRate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaxRateImplCopyWith<_$TaxRateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Status _$StatusFromJson(Map<String, dynamic> json) {
  return _Status.fromJson(json);
}

/// @nodoc
mixin _$Status {
  @JsonKey(name: "value")
  String? get value => throw _privateConstructorUsedError;
  @JsonKey(name: "label")
  String? get label => throw _privateConstructorUsedError;
  @JsonKey(name: "color")
  String? get color => throw _privateConstructorUsedError;

  /// Serializes this Status to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Status
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StatusCopyWith<Status> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StatusCopyWith<$Res> {
  factory $StatusCopyWith(Status value, $Res Function(Status) then) =
      _$StatusCopyWithImpl<$Res, Status>;
  @useResult
  $Res call(
      {@JsonKey(name: "value") String? value,
      @JsonKey(name: "label") String? label,
      @JsonKey(name: "color") String? color});
}

/// @nodoc
class _$StatusCopyWithImpl<$Res, $Val extends Status>
    implements $StatusCopyWith<$Res> {
  _$StatusCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Status
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = freezed,
    Object? label = freezed,
    Object? color = freezed,
  }) {
    return _then(_value.copyWith(
      value: freezed == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String?,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StatusImplCopyWith<$Res> implements $StatusCopyWith<$Res> {
  factory _$$StatusImplCopyWith(
          _$StatusImpl value, $Res Function(_$StatusImpl) then) =
      __$$StatusImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "value") String? value,
      @JsonKey(name: "label") String? label,
      @JsonKey(name: "color") String? color});
}

/// @nodoc
class __$$StatusImplCopyWithImpl<$Res>
    extends _$StatusCopyWithImpl<$Res, _$StatusImpl>
    implements _$$StatusImplCopyWith<$Res> {
  __$$StatusImplCopyWithImpl(
      _$StatusImpl _value, $Res Function(_$StatusImpl) _then)
      : super(_value, _then);

  /// Create a copy of Status
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = freezed,
    Object? label = freezed,
    Object? color = freezed,
  }) {
    return _then(_$StatusImpl(
      value: freezed == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String?,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
      color: freezed == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StatusImpl implements _Status {
  const _$StatusImpl(
      {@JsonKey(name: "value") required this.value,
      @JsonKey(name: "label") required this.label,
      @JsonKey(name: "color") required this.color});

  factory _$StatusImpl.fromJson(Map<String, dynamic> json) =>
      _$$StatusImplFromJson(json);

  @override
  @JsonKey(name: "value")
  final String? value;
  @override
  @JsonKey(name: "label")
  final String? label;
  @override
  @JsonKey(name: "color")
  final String? color;

  @override
  String toString() {
    return 'Status(value: $value, label: $label, color: $color)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StatusImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.label, label) || other.label == label) &&
            (identical(other.color, color) || other.color == color));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, label, color);

  /// Create a copy of Status
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StatusImplCopyWith<_$StatusImpl> get copyWith =>
      __$$StatusImplCopyWithImpl<_$StatusImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StatusImplToJson(
      this,
    );
  }
}

abstract class _Status implements Status {
  const factory _Status(
      {@JsonKey(name: "value") required final String? value,
      @JsonKey(name: "label") required final String? label,
      @JsonKey(name: "color") required final String? color}) = _$StatusImpl;

  factory _Status.fromJson(Map<String, dynamic> json) = _$StatusImpl.fromJson;

  @override
  @JsonKey(name: "value")
  String? get value;
  @override
  @JsonKey(name: "label")
  String? get label;
  @override
  @JsonKey(name: "color")
  String? get color;

  /// Create a copy of Status
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StatusImplCopyWith<_$StatusImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Type _$TypeFromJson(Map<String, dynamic> json) {
  return _Type.fromJson(json);
}

/// @nodoc
mixin _$Type {
  @JsonKey(name: "value")
  String? get value => throw _privateConstructorUsedError;
  @JsonKey(name: "label")
  String? get label => throw _privateConstructorUsedError;

  /// Serializes this Type to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Type
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TypeCopyWith<Type> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TypeCopyWith<$Res> {
  factory $TypeCopyWith(Type value, $Res Function(Type) then) =
      _$TypeCopyWithImpl<$Res, Type>;
  @useResult
  $Res call(
      {@JsonKey(name: "value") String? value,
      @JsonKey(name: "label") String? label});
}

/// @nodoc
class _$TypeCopyWithImpl<$Res, $Val extends Type>
    implements $TypeCopyWith<$Res> {
  _$TypeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Type
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = freezed,
    Object? label = freezed,
  }) {
    return _then(_value.copyWith(
      value: freezed == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String?,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TypeImplCopyWith<$Res> implements $TypeCopyWith<$Res> {
  factory _$$TypeImplCopyWith(
          _$TypeImpl value, $Res Function(_$TypeImpl) then) =
      __$$TypeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "value") String? value,
      @JsonKey(name: "label") String? label});
}

/// @nodoc
class __$$TypeImplCopyWithImpl<$Res>
    extends _$TypeCopyWithImpl<$Res, _$TypeImpl>
    implements _$$TypeImplCopyWith<$Res> {
  __$$TypeImplCopyWithImpl(_$TypeImpl _value, $Res Function(_$TypeImpl) _then)
      : super(_value, _then);

  /// Create a copy of Type
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = freezed,
    Object? label = freezed,
  }) {
    return _then(_$TypeImpl(
      value: freezed == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String?,
      label: freezed == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TypeImpl implements _Type {
  const _$TypeImpl(
      {@JsonKey(name: "value") required this.value,
      @JsonKey(name: "label") required this.label});

  factory _$TypeImpl.fromJson(Map<String, dynamic> json) =>
      _$$TypeImplFromJson(json);

  @override
  @JsonKey(name: "value")
  final String? value;
  @override
  @JsonKey(name: "label")
  final String? label;

  @override
  String toString() {
    return 'Type(value: $value, label: $label)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TypeImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, label);

  /// Create a copy of Type
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TypeImplCopyWith<_$TypeImpl> get copyWith =>
      __$$TypeImplCopyWithImpl<_$TypeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TypeImplToJson(
      this,
    );
  }
}

abstract class _Type implements Type {
  const factory _Type(
      {@JsonKey(name: "value") required final String? value,
      @JsonKey(name: "label") required final String? label}) = _$TypeImpl;

  factory _Type.fromJson(Map<String, dynamic> json) = _$TypeImpl.fromJson;

  @override
  @JsonKey(name: "value")
  String? get value;
  @override
  @JsonKey(name: "label")
  String? get label;

  /// Create a copy of Type
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TypeImplCopyWith<_$TypeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Meta _$MetaFromJson(Map<String, dynamic> json) {
  return _Meta.fromJson(json);
}

/// @nodoc
mixin _$Meta {
  @JsonKey(name: "searchableColumns")
  List<String>? get searchableColumns => throw _privateConstructorUsedError;
  @JsonKey(name: "sortableColumns")
  List<String>? get sortableColumns => throw _privateConstructorUsedError;
  @JsonKey(name: "filters")
  List<dynamic> get filters => throw _privateConstructorUsedError;
  @JsonKey(name: "availableFilters")
  List<AvailableFilter>? get availableFilters =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "exportables")
  List<dynamic>? get exportables => throw _privateConstructorUsedError;
  @JsonKey(name: "aggregations")
  dynamic? get aggregations => throw _privateConstructorUsedError;
  @JsonKey(name: "scoutEnabled")
  bool get scoutEnabled => throw _privateConstructorUsedError;
  @JsonKey(name: "current_page")
  int? get currentPage => throw _privateConstructorUsedError;
  @JsonKey(name: "last_page")
  int? get lastPage => throw _privateConstructorUsedError;
  @JsonKey(name: "total")
  int? get total => throw _privateConstructorUsedError;
  @JsonKey(name: "per_page")
  int? get perPage => throw _privateConstructorUsedError;
  @JsonKey(name: "from")
  int? get from => throw _privateConstructorUsedError;
  @JsonKey(name: "to")
  int? get to => throw _privateConstructorUsedError;
  @JsonKey(name: "total_pages")
  int? get totalPages => throw _privateConstructorUsedError;
  @JsonKey(name: "per_page_options")
  List<int>? get perPageOptions => throw _privateConstructorUsedError;
  @JsonKey(name: "prefix")
  String? get prefix => throw _privateConstructorUsedError;
  @JsonKey(name: "debounceDelay")
  int get debounceDelay => throw _privateConstructorUsedError;

  /// Serializes this Meta to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Meta
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MetaCopyWith<Meta> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MetaCopyWith<$Res> {
  factory $MetaCopyWith(Meta value, $Res Function(Meta) then) =
      _$MetaCopyWithImpl<$Res, Meta>;
  @useResult
  $Res call(
      {@JsonKey(name: "searchableColumns") List<String>? searchableColumns,
      @JsonKey(name: "sortableColumns") List<String>? sortableColumns,
      @JsonKey(name: "filters") List<dynamic> filters,
      @JsonKey(name: "availableFilters")
      List<AvailableFilter>? availableFilters,
      @JsonKey(name: "exportables") List<dynamic>? exportables,
      @JsonKey(name: "aggregations") dynamic? aggregations,
      @JsonKey(name: "scoutEnabled") bool scoutEnabled,
      @JsonKey(name: "current_page") int? currentPage,
      @JsonKey(name: "last_page") int? lastPage,
      @JsonKey(name: "total") int? total,
      @JsonKey(name: "per_page") int? perPage,
      @JsonKey(name: "from") int? from,
      @JsonKey(name: "to") int? to,
      @JsonKey(name: "total_pages") int? totalPages,
      @JsonKey(name: "per_page_options") List<int>? perPageOptions,
      @JsonKey(name: "prefix") String? prefix,
      @JsonKey(name: "debounceDelay") int debounceDelay});
}

/// @nodoc
class _$MetaCopyWithImpl<$Res, $Val extends Meta>
    implements $MetaCopyWith<$Res> {
  _$MetaCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Meta
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? searchableColumns = freezed,
    Object? sortableColumns = freezed,
    Object? filters = null,
    Object? availableFilters = freezed,
    Object? exportables = freezed,
    Object? aggregations = freezed,
    Object? scoutEnabled = null,
    Object? currentPage = freezed,
    Object? lastPage = freezed,
    Object? total = freezed,
    Object? perPage = freezed,
    Object? from = freezed,
    Object? to = freezed,
    Object? totalPages = freezed,
    Object? perPageOptions = freezed,
    Object? prefix = freezed,
    Object? debounceDelay = null,
  }) {
    return _then(_value.copyWith(
      searchableColumns: freezed == searchableColumns
          ? _value.searchableColumns
          : searchableColumns // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      sortableColumns: freezed == sortableColumns
          ? _value.sortableColumns
          : sortableColumns // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      filters: null == filters
          ? _value.filters
          : filters // ignore: cast_nullable_to_non_nullable
              as List<dynamic>,
      availableFilters: freezed == availableFilters
          ? _value.availableFilters
          : availableFilters // ignore: cast_nullable_to_non_nullable
              as List<AvailableFilter>?,
      exportables: freezed == exportables
          ? _value.exportables
          : exportables // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
      aggregations: freezed == aggregations
          ? _value.aggregations
          : aggregations // ignore: cast_nullable_to_non_nullable
              as dynamic?,
      scoutEnabled: null == scoutEnabled
          ? _value.scoutEnabled
          : scoutEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      currentPage: freezed == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int?,
      lastPage: freezed == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int?,
      total: freezed == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int?,
      perPage: freezed == perPage
          ? _value.perPage
          : perPage // ignore: cast_nullable_to_non_nullable
              as int?,
      from: freezed == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as int?,
      to: freezed == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPages: freezed == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int?,
      perPageOptions: freezed == perPageOptions
          ? _value.perPageOptions
          : perPageOptions // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      prefix: freezed == prefix
          ? _value.prefix
          : prefix // ignore: cast_nullable_to_non_nullable
              as String?,
      debounceDelay: null == debounceDelay
          ? _value.debounceDelay
          : debounceDelay // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MetaImplCopyWith<$Res> implements $MetaCopyWith<$Res> {
  factory _$$MetaImplCopyWith(
          _$MetaImpl value, $Res Function(_$MetaImpl) then) =
      __$$MetaImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "searchableColumns") List<String>? searchableColumns,
      @JsonKey(name: "sortableColumns") List<String>? sortableColumns,
      @JsonKey(name: "filters") List<dynamic> filters,
      @JsonKey(name: "availableFilters")
      List<AvailableFilter>? availableFilters,
      @JsonKey(name: "exportables") List<dynamic>? exportables,
      @JsonKey(name: "aggregations") dynamic? aggregations,
      @JsonKey(name: "scoutEnabled") bool scoutEnabled,
      @JsonKey(name: "current_page") int? currentPage,
      @JsonKey(name: "last_page") int? lastPage,
      @JsonKey(name: "total") int? total,
      @JsonKey(name: "per_page") int? perPage,
      @JsonKey(name: "from") int? from,
      @JsonKey(name: "to") int? to,
      @JsonKey(name: "total_pages") int? totalPages,
      @JsonKey(name: "per_page_options") List<int>? perPageOptions,
      @JsonKey(name: "prefix") String? prefix,
      @JsonKey(name: "debounceDelay") int debounceDelay});
}

/// @nodoc
class __$$MetaImplCopyWithImpl<$Res>
    extends _$MetaCopyWithImpl<$Res, _$MetaImpl>
    implements _$$MetaImplCopyWith<$Res> {
  __$$MetaImplCopyWithImpl(_$MetaImpl _value, $Res Function(_$MetaImpl) _then)
      : super(_value, _then);

  /// Create a copy of Meta
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? searchableColumns = freezed,
    Object? sortableColumns = freezed,
    Object? filters = null,
    Object? availableFilters = freezed,
    Object? exportables = freezed,
    Object? aggregations = freezed,
    Object? scoutEnabled = null,
    Object? currentPage = freezed,
    Object? lastPage = freezed,
    Object? total = freezed,
    Object? perPage = freezed,
    Object? from = freezed,
    Object? to = freezed,
    Object? totalPages = freezed,
    Object? perPageOptions = freezed,
    Object? prefix = freezed,
    Object? debounceDelay = null,
  }) {
    return _then(_$MetaImpl(
      searchableColumns: freezed == searchableColumns
          ? _value._searchableColumns
          : searchableColumns // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      sortableColumns: freezed == sortableColumns
          ? _value._sortableColumns
          : sortableColumns // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      filters: null == filters
          ? _value._filters
          : filters // ignore: cast_nullable_to_non_nullable
              as List<dynamic>,
      availableFilters: freezed == availableFilters
          ? _value._availableFilters
          : availableFilters // ignore: cast_nullable_to_non_nullable
              as List<AvailableFilter>?,
      exportables: freezed == exportables
          ? _value._exportables
          : exportables // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
      aggregations: freezed == aggregations
          ? _value.aggregations
          : aggregations // ignore: cast_nullable_to_non_nullable
              as dynamic?,
      scoutEnabled: null == scoutEnabled
          ? _value.scoutEnabled
          : scoutEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      currentPage: freezed == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int?,
      lastPage: freezed == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int?,
      total: freezed == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int?,
      perPage: freezed == perPage
          ? _value.perPage
          : perPage // ignore: cast_nullable_to_non_nullable
              as int?,
      from: freezed == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as int?,
      to: freezed == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPages: freezed == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int?,
      perPageOptions: freezed == perPageOptions
          ? _value._perPageOptions
          : perPageOptions // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      prefix: freezed == prefix
          ? _value.prefix
          : prefix // ignore: cast_nullable_to_non_nullable
              as String?,
      debounceDelay: null == debounceDelay
          ? _value.debounceDelay
          : debounceDelay // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MetaImpl implements _Meta {
  const _$MetaImpl(
      {@JsonKey(name: "searchableColumns")
      required final List<String>? searchableColumns,
      @JsonKey(name: "sortableColumns")
      required final List<String>? sortableColumns,
      @JsonKey(name: "filters") required final List<dynamic> filters,
      @JsonKey(name: "availableFilters")
      required final List<AvailableFilter>? availableFilters,
      @JsonKey(name: "exportables") required final List<dynamic>? exportables,
      @JsonKey(name: "aggregations") required this.aggregations,
      @JsonKey(name: "scoutEnabled") required this.scoutEnabled,
      @JsonKey(name: "current_page") required this.currentPage,
      @JsonKey(name: "last_page") required this.lastPage,
      @JsonKey(name: "total") required this.total,
      @JsonKey(name: "per_page") required this.perPage,
      @JsonKey(name: "from") required this.from,
      @JsonKey(name: "to") required this.to,
      @JsonKey(name: "total_pages") required this.totalPages,
      @JsonKey(name: "per_page_options")
      required final List<int>? perPageOptions,
      @JsonKey(name: "prefix") required this.prefix,
      @JsonKey(name: "debounceDelay") required this.debounceDelay})
      : _searchableColumns = searchableColumns,
        _sortableColumns = sortableColumns,
        _filters = filters,
        _availableFilters = availableFilters,
        _exportables = exportables,
        _perPageOptions = perPageOptions;

  factory _$MetaImpl.fromJson(Map<String, dynamic> json) =>
      _$$MetaImplFromJson(json);

  final List<String>? _searchableColumns;
  @override
  @JsonKey(name: "searchableColumns")
  List<String>? get searchableColumns {
    final value = _searchableColumns;
    if (value == null) return null;
    if (_searchableColumns is EqualUnmodifiableListView)
      return _searchableColumns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<String>? _sortableColumns;
  @override
  @JsonKey(name: "sortableColumns")
  List<String>? get sortableColumns {
    final value = _sortableColumns;
    if (value == null) return null;
    if (_sortableColumns is EqualUnmodifiableListView) return _sortableColumns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<dynamic> _filters;
  @override
  @JsonKey(name: "filters")
  List<dynamic> get filters {
    if (_filters is EqualUnmodifiableListView) return _filters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filters);
  }

  final List<AvailableFilter>? _availableFilters;
  @override
  @JsonKey(name: "availableFilters")
  List<AvailableFilter>? get availableFilters {
    final value = _availableFilters;
    if (value == null) return null;
    if (_availableFilters is EqualUnmodifiableListView)
      return _availableFilters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<dynamic>? _exportables;
  @override
  @JsonKey(name: "exportables")
  List<dynamic>? get exportables {
    final value = _exportables;
    if (value == null) return null;
    if (_exportables is EqualUnmodifiableListView) return _exportables;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "aggregations")
  final dynamic? aggregations;
  @override
  @JsonKey(name: "scoutEnabled")
  final bool scoutEnabled;
  @override
  @JsonKey(name: "current_page")
  final int? currentPage;
  @override
  @JsonKey(name: "last_page")
  final int? lastPage;
  @override
  @JsonKey(name: "total")
  final int? total;
  @override
  @JsonKey(name: "per_page")
  final int? perPage;
  @override
  @JsonKey(name: "from")
  final int? from;
  @override
  @JsonKey(name: "to")
  final int? to;
  @override
  @JsonKey(name: "total_pages")
  final int? totalPages;
  final List<int>? _perPageOptions;
  @override
  @JsonKey(name: "per_page_options")
  List<int>? get perPageOptions {
    final value = _perPageOptions;
    if (value == null) return null;
    if (_perPageOptions is EqualUnmodifiableListView) return _perPageOptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: "prefix")
  final String? prefix;
  @override
  @JsonKey(name: "debounceDelay")
  final int debounceDelay;

  @override
  String toString() {
    return 'Meta(searchableColumns: $searchableColumns, sortableColumns: $sortableColumns, filters: $filters, availableFilters: $availableFilters, exportables: $exportables, aggregations: $aggregations, scoutEnabled: $scoutEnabled, currentPage: $currentPage, lastPage: $lastPage, total: $total, perPage: $perPage, from: $from, to: $to, totalPages: $totalPages, perPageOptions: $perPageOptions, prefix: $prefix, debounceDelay: $debounceDelay)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MetaImpl &&
            const DeepCollectionEquality()
                .equals(other._searchableColumns, _searchableColumns) &&
            const DeepCollectionEquality()
                .equals(other._sortableColumns, _sortableColumns) &&
            const DeepCollectionEquality().equals(other._filters, _filters) &&
            const DeepCollectionEquality()
                .equals(other._availableFilters, _availableFilters) &&
            const DeepCollectionEquality()
                .equals(other._exportables, _exportables) &&
            const DeepCollectionEquality()
                .equals(other.aggregations, aggregations) &&
            (identical(other.scoutEnabled, scoutEnabled) ||
                other.scoutEnabled == scoutEnabled) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.lastPage, lastPage) ||
                other.lastPage == lastPage) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.perPage, perPage) || other.perPage == perPage) &&
            (identical(other.from, from) || other.from == from) &&
            (identical(other.to, to) || other.to == to) &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages) &&
            const DeepCollectionEquality()
                .equals(other._perPageOptions, _perPageOptions) &&
            (identical(other.prefix, prefix) || other.prefix == prefix) &&
            (identical(other.debounceDelay, debounceDelay) ||
                other.debounceDelay == debounceDelay));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_searchableColumns),
      const DeepCollectionEquality().hash(_sortableColumns),
      const DeepCollectionEquality().hash(_filters),
      const DeepCollectionEquality().hash(_availableFilters),
      const DeepCollectionEquality().hash(_exportables),
      const DeepCollectionEquality().hash(aggregations),
      scoutEnabled,
      currentPage,
      lastPage,
      total,
      perPage,
      from,
      to,
      totalPages,
      const DeepCollectionEquality().hash(_perPageOptions),
      prefix,
      debounceDelay);

  /// Create a copy of Meta
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MetaImplCopyWith<_$MetaImpl> get copyWith =>
      __$$MetaImplCopyWithImpl<_$MetaImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MetaImplToJson(
      this,
    );
  }
}

abstract class _Meta implements Meta {
  const factory _Meta(
      {@JsonKey(name: "searchableColumns")
      required final List<String>? searchableColumns,
      @JsonKey(name: "sortableColumns")
      required final List<String>? sortableColumns,
      @JsonKey(name: "filters") required final List<dynamic> filters,
      @JsonKey(name: "availableFilters")
      required final List<AvailableFilter>? availableFilters,
      @JsonKey(name: "exportables") required final List<dynamic>? exportables,
      @JsonKey(name: "aggregations") required final dynamic? aggregations,
      @JsonKey(name: "scoutEnabled") required final bool scoutEnabled,
      @JsonKey(name: "current_page") required final int? currentPage,
      @JsonKey(name: "last_page") required final int? lastPage,
      @JsonKey(name: "total") required final int? total,
      @JsonKey(name: "per_page") required final int? perPage,
      @JsonKey(name: "from") required final int? from,
      @JsonKey(name: "to") required final int? to,
      @JsonKey(name: "total_pages") required final int? totalPages,
      @JsonKey(name: "per_page_options")
      required final List<int>? perPageOptions,
      @JsonKey(name: "prefix") required final String? prefix,
      @JsonKey(name: "debounceDelay")
      required final int debounceDelay}) = _$MetaImpl;

  factory _Meta.fromJson(Map<String, dynamic> json) = _$MetaImpl.fromJson;

  @override
  @JsonKey(name: "searchableColumns")
  List<String>? get searchableColumns;
  @override
  @JsonKey(name: "sortableColumns")
  List<String>? get sortableColumns;
  @override
  @JsonKey(name: "filters")
  List<dynamic> get filters;
  @override
  @JsonKey(name: "availableFilters")
  List<AvailableFilter>? get availableFilters;
  @override
  @JsonKey(name: "exportables")
  List<dynamic>? get exportables;
  @override
  @JsonKey(name: "aggregations")
  dynamic? get aggregations;
  @override
  @JsonKey(name: "scoutEnabled")
  bool get scoutEnabled;
  @override
  @JsonKey(name: "current_page")
  int? get currentPage;
  @override
  @JsonKey(name: "last_page")
  int? get lastPage;
  @override
  @JsonKey(name: "total")
  int? get total;
  @override
  @JsonKey(name: "per_page")
  int? get perPage;
  @override
  @JsonKey(name: "from")
  int? get from;
  @override
  @JsonKey(name: "to")
  int? get to;
  @override
  @JsonKey(name: "total_pages")
  int? get totalPages;
  @override
  @JsonKey(name: "per_page_options")
  List<int>? get perPageOptions;
  @override
  @JsonKey(name: "prefix")
  String? get prefix;
  @override
  @JsonKey(name: "debounceDelay")
  int get debounceDelay;

  /// Create a copy of Meta
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MetaImplCopyWith<_$MetaImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AvailableFilter _$AvailableFilterFromJson(Map<String, dynamic> json) {
  return _AvailableFilter.fromJson(json);
}

/// @nodoc
mixin _$AvailableFilter {
  @JsonKey(name: "type")
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: "column")
  String get column => throw _privateConstructorUsedError;
  @JsonKey(name: "label")
  String get label => throw _privateConstructorUsedError;
  @JsonKey(name: "options")
  List<Type> get options => throw _privateConstructorUsedError;
  @JsonKey(name: "default")
  dynamic get availableFilterDefault => throw _privateConstructorUsedError;
  @JsonKey(name: "multiple")
  bool get multiple => throw _privateConstructorUsedError;
  @JsonKey(name: "placeholder")
  String get placeholder => throw _privateConstructorUsedError;
  @JsonKey(name: "selectedValue")
  dynamic get selectedValue => throw _privateConstructorUsedError;

  /// Serializes this AvailableFilter to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AvailableFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AvailableFilterCopyWith<AvailableFilter> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AvailableFilterCopyWith<$Res> {
  factory $AvailableFilterCopyWith(
          AvailableFilter value, $Res Function(AvailableFilter) then) =
      _$AvailableFilterCopyWithImpl<$Res, AvailableFilter>;
  @useResult
  $Res call(
      {@JsonKey(name: "type") String type,
      @JsonKey(name: "column") String column,
      @JsonKey(name: "label") String label,
      @JsonKey(name: "options") List<Type> options,
      @JsonKey(name: "default") dynamic availableFilterDefault,
      @JsonKey(name: "multiple") bool multiple,
      @JsonKey(name: "placeholder") String placeholder,
      @JsonKey(name: "selectedValue") dynamic selectedValue});
}

/// @nodoc
class _$AvailableFilterCopyWithImpl<$Res, $Val extends AvailableFilter>
    implements $AvailableFilterCopyWith<$Res> {
  _$AvailableFilterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AvailableFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? column = null,
    Object? label = null,
    Object? options = null,
    Object? availableFilterDefault = freezed,
    Object? multiple = null,
    Object? placeholder = null,
    Object? selectedValue = freezed,
  }) {
    return _then(_value.copyWith(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      column: null == column
          ? _value.column
          : column // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      options: null == options
          ? _value.options
          : options // ignore: cast_nullable_to_non_nullable
              as List<Type>,
      availableFilterDefault: freezed == availableFilterDefault
          ? _value.availableFilterDefault
          : availableFilterDefault // ignore: cast_nullable_to_non_nullable
              as dynamic,
      multiple: null == multiple
          ? _value.multiple
          : multiple // ignore: cast_nullable_to_non_nullable
              as bool,
      placeholder: null == placeholder
          ? _value.placeholder
          : placeholder // ignore: cast_nullable_to_non_nullable
              as String,
      selectedValue: freezed == selectedValue
          ? _value.selectedValue
          : selectedValue // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AvailableFilterImplCopyWith<$Res>
    implements $AvailableFilterCopyWith<$Res> {
  factory _$$AvailableFilterImplCopyWith(_$AvailableFilterImpl value,
          $Res Function(_$AvailableFilterImpl) then) =
      __$$AvailableFilterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "type") String type,
      @JsonKey(name: "column") String column,
      @JsonKey(name: "label") String label,
      @JsonKey(name: "options") List<Type> options,
      @JsonKey(name: "default") dynamic availableFilterDefault,
      @JsonKey(name: "multiple") bool multiple,
      @JsonKey(name: "placeholder") String placeholder,
      @JsonKey(name: "selectedValue") dynamic selectedValue});
}

/// @nodoc
class __$$AvailableFilterImplCopyWithImpl<$Res>
    extends _$AvailableFilterCopyWithImpl<$Res, _$AvailableFilterImpl>
    implements _$$AvailableFilterImplCopyWith<$Res> {
  __$$AvailableFilterImplCopyWithImpl(
      _$AvailableFilterImpl _value, $Res Function(_$AvailableFilterImpl) _then)
      : super(_value, _then);

  /// Create a copy of AvailableFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? column = null,
    Object? label = null,
    Object? options = null,
    Object? availableFilterDefault = freezed,
    Object? multiple = null,
    Object? placeholder = null,
    Object? selectedValue = freezed,
  }) {
    return _then(_$AvailableFilterImpl(
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      column: null == column
          ? _value.column
          : column // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
      options: null == options
          ? _value._options
          : options // ignore: cast_nullable_to_non_nullable
              as List<Type>,
      availableFilterDefault: freezed == availableFilterDefault
          ? _value.availableFilterDefault
          : availableFilterDefault // ignore: cast_nullable_to_non_nullable
              as dynamic,
      multiple: null == multiple
          ? _value.multiple
          : multiple // ignore: cast_nullable_to_non_nullable
              as bool,
      placeholder: null == placeholder
          ? _value.placeholder
          : placeholder // ignore: cast_nullable_to_non_nullable
              as String,
      selectedValue: freezed == selectedValue
          ? _value.selectedValue
          : selectedValue // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AvailableFilterImpl implements _AvailableFilter {
  const _$AvailableFilterImpl(
      {@JsonKey(name: "type") required this.type,
      @JsonKey(name: "column") required this.column,
      @JsonKey(name: "label") required this.label,
      @JsonKey(name: "options") required final List<Type> options,
      @JsonKey(name: "default") required this.availableFilterDefault,
      @JsonKey(name: "multiple") required this.multiple,
      @JsonKey(name: "placeholder") required this.placeholder,
      @JsonKey(name: "selectedValue") required this.selectedValue})
      : _options = options;

  factory _$AvailableFilterImpl.fromJson(Map<String, dynamic> json) =>
      _$$AvailableFilterImplFromJson(json);

  @override
  @JsonKey(name: "type")
  final String type;
  @override
  @JsonKey(name: "column")
  final String column;
  @override
  @JsonKey(name: "label")
  final String label;
  final List<Type> _options;
  @override
  @JsonKey(name: "options")
  List<Type> get options {
    if (_options is EqualUnmodifiableListView) return _options;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_options);
  }

  @override
  @JsonKey(name: "default")
  final dynamic availableFilterDefault;
  @override
  @JsonKey(name: "multiple")
  final bool multiple;
  @override
  @JsonKey(name: "placeholder")
  final String placeholder;
  @override
  @JsonKey(name: "selectedValue")
  final dynamic selectedValue;

  @override
  String toString() {
    return 'AvailableFilter(type: $type, column: $column, label: $label, options: $options, availableFilterDefault: $availableFilterDefault, multiple: $multiple, placeholder: $placeholder, selectedValue: $selectedValue)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AvailableFilterImpl &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.column, column) || other.column == column) &&
            (identical(other.label, label) || other.label == label) &&
            const DeepCollectionEquality().equals(other._options, _options) &&
            const DeepCollectionEquality()
                .equals(other.availableFilterDefault, availableFilterDefault) &&
            (identical(other.multiple, multiple) ||
                other.multiple == multiple) &&
            (identical(other.placeholder, placeholder) ||
                other.placeholder == placeholder) &&
            const DeepCollectionEquality()
                .equals(other.selectedValue, selectedValue));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      type,
      column,
      label,
      const DeepCollectionEquality().hash(_options),
      const DeepCollectionEquality().hash(availableFilterDefault),
      multiple,
      placeholder,
      const DeepCollectionEquality().hash(selectedValue));

  /// Create a copy of AvailableFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AvailableFilterImplCopyWith<_$AvailableFilterImpl> get copyWith =>
      __$$AvailableFilterImplCopyWithImpl<_$AvailableFilterImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AvailableFilterImplToJson(
      this,
    );
  }
}

abstract class _AvailableFilter implements AvailableFilter {
  const factory _AvailableFilter(
      {@JsonKey(name: "type") required final String type,
      @JsonKey(name: "column") required final String column,
      @JsonKey(name: "label") required final String label,
      @JsonKey(name: "options") required final List<Type> options,
      @JsonKey(name: "default") required final dynamic availableFilterDefault,
      @JsonKey(name: "multiple") required final bool multiple,
      @JsonKey(name: "placeholder") required final String placeholder,
      @JsonKey(name: "selectedValue")
      required final dynamic selectedValue}) = _$AvailableFilterImpl;

  factory _AvailableFilter.fromJson(Map<String, dynamic> json) =
      _$AvailableFilterImpl.fromJson;

  @override
  @JsonKey(name: "type")
  String get type;
  @override
  @JsonKey(name: "column")
  String get column;
  @override
  @JsonKey(name: "label")
  String get label;
  @override
  @JsonKey(name: "options")
  List<Type> get options;
  @override
  @JsonKey(name: "default")
  dynamic get availableFilterDefault;
  @override
  @JsonKey(name: "multiple")
  bool get multiple;
  @override
  @JsonKey(name: "placeholder")
  String get placeholder;
  @override
  @JsonKey(name: "selectedValue")
  dynamic get selectedValue;

  /// Create a copy of AvailableFilter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AvailableFilterImplCopyWith<_$AvailableFilterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
