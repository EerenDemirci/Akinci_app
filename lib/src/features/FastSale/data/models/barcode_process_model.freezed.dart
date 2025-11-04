// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'barcode_process_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BarcodeProcessModel _$BarcodeProcessModelFromJson(Map<String, dynamic> json) {
  return _BarcodeProcessModel.fromJson(json);
}

/// @nodoc
mixin _$BarcodeProcessModel {
  @JsonKey(name: "status")
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: "message")
  String get message => throw _privateConstructorUsedError;
  @JsonKey(name: "product")
  BarcodeProduct? get product => throw _privateConstructorUsedError;
  @JsonKey(name: "barcode_weighted")
  String? get barcodeWeighted => throw _privateConstructorUsedError;
  @JsonKey(name: "scanned_quantity")
  String? get scannedQuantity => throw _privateConstructorUsedError;
  @JsonKey(name: "barcode")
  String? get barcode => throw _privateConstructorUsedError;

  /// Serializes this BarcodeProcessModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BarcodeProcessModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BarcodeProcessModelCopyWith<BarcodeProcessModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BarcodeProcessModelCopyWith<$Res> {
  factory $BarcodeProcessModelCopyWith(
          BarcodeProcessModel value, $Res Function(BarcodeProcessModel) then) =
      _$BarcodeProcessModelCopyWithImpl<$Res, BarcodeProcessModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "status") String status,
      @JsonKey(name: "message") String message,
      @JsonKey(name: "product") BarcodeProduct? product,
      @JsonKey(name: "barcode_weighted") String? barcodeWeighted,
      @JsonKey(name: "scanned_quantity") String? scannedQuantity,
      @JsonKey(name: "barcode") String? barcode});

  $BarcodeProductCopyWith<$Res>? get product;
}

/// @nodoc
class _$BarcodeProcessModelCopyWithImpl<$Res, $Val extends BarcodeProcessModel>
    implements $BarcodeProcessModelCopyWith<$Res> {
  _$BarcodeProcessModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BarcodeProcessModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? product = freezed,
    Object? barcodeWeighted = freezed,
    Object? scannedQuantity = freezed,
    Object? barcode = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      product: freezed == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as BarcodeProduct?,
      barcodeWeighted: freezed == barcodeWeighted
          ? _value.barcodeWeighted
          : barcodeWeighted // ignore: cast_nullable_to_non_nullable
              as String?,
      scannedQuantity: freezed == scannedQuantity
          ? _value.scannedQuantity
          : scannedQuantity // ignore: cast_nullable_to_non_nullable
              as String?,
      barcode: freezed == barcode
          ? _value.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of BarcodeProcessModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $BarcodeProductCopyWith<$Res>? get product {
    if (_value.product == null) {
      return null;
    }

    return $BarcodeProductCopyWith<$Res>(_value.product!, (value) {
      return _then(_value.copyWith(product: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BarcodeProcessModelImplCopyWith<$Res>
    implements $BarcodeProcessModelCopyWith<$Res> {
  factory _$$BarcodeProcessModelImplCopyWith(_$BarcodeProcessModelImpl value,
          $Res Function(_$BarcodeProcessModelImpl) then) =
      __$$BarcodeProcessModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "status") String status,
      @JsonKey(name: "message") String message,
      @JsonKey(name: "product") BarcodeProduct? product,
      @JsonKey(name: "barcode_weighted") String? barcodeWeighted,
      @JsonKey(name: "scanned_quantity") String? scannedQuantity,
      @JsonKey(name: "barcode") String? barcode});

  @override
  $BarcodeProductCopyWith<$Res>? get product;
}

/// @nodoc
class __$$BarcodeProcessModelImplCopyWithImpl<$Res>
    extends _$BarcodeProcessModelCopyWithImpl<$Res, _$BarcodeProcessModelImpl>
    implements _$$BarcodeProcessModelImplCopyWith<$Res> {
  __$$BarcodeProcessModelImplCopyWithImpl(_$BarcodeProcessModelImpl _value,
      $Res Function(_$BarcodeProcessModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of BarcodeProcessModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? message = null,
    Object? product = freezed,
    Object? barcodeWeighted = freezed,
    Object? scannedQuantity = freezed,
    Object? barcode = freezed,
  }) {
    return _then(_$BarcodeProcessModelImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      product: freezed == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as BarcodeProduct?,
      barcodeWeighted: freezed == barcodeWeighted
          ? _value.barcodeWeighted
          : barcodeWeighted // ignore: cast_nullable_to_non_nullable
              as String?,
      scannedQuantity: freezed == scannedQuantity
          ? _value.scannedQuantity
          : scannedQuantity // ignore: cast_nullable_to_non_nullable
              as String?,
      barcode: freezed == barcode
          ? _value.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BarcodeProcessModelImpl implements _BarcodeProcessModel {
  const _$BarcodeProcessModelImpl(
      {@JsonKey(name: "status") required this.status,
      @JsonKey(name: "message") required this.message,
      @JsonKey(name: "product") this.product,
      @JsonKey(name: "barcode_weighted") this.barcodeWeighted,
      @JsonKey(name: "scanned_quantity") this.scannedQuantity,
      @JsonKey(name: "barcode") this.barcode});

  factory _$BarcodeProcessModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BarcodeProcessModelImplFromJson(json);

  @override
  @JsonKey(name: "status")
  final String status;
  @override
  @JsonKey(name: "message")
  final String message;
  @override
  @JsonKey(name: "product")
  final BarcodeProduct? product;
  @override
  @JsonKey(name: "barcode_weighted")
  final String? barcodeWeighted;
  @override
  @JsonKey(name: "scanned_quantity")
  final String? scannedQuantity;
  @override
  @JsonKey(name: "barcode")
  final String? barcode;

  @override
  String toString() {
    return 'BarcodeProcessModel(status: $status, message: $message, product: $product, barcodeWeighted: $barcodeWeighted, scannedQuantity: $scannedQuantity, barcode: $barcode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BarcodeProcessModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.product, product) || other.product == product) &&
            (identical(other.barcodeWeighted, barcodeWeighted) ||
                other.barcodeWeighted == barcodeWeighted) &&
            (identical(other.scannedQuantity, scannedQuantity) ||
                other.scannedQuantity == scannedQuantity) &&
            (identical(other.barcode, barcode) || other.barcode == barcode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, message, product,
      barcodeWeighted, scannedQuantity, barcode);

  /// Create a copy of BarcodeProcessModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BarcodeProcessModelImplCopyWith<_$BarcodeProcessModelImpl> get copyWith =>
      __$$BarcodeProcessModelImplCopyWithImpl<_$BarcodeProcessModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BarcodeProcessModelImplToJson(
      this,
    );
  }
}

abstract class _BarcodeProcessModel implements BarcodeProcessModel {
  const factory _BarcodeProcessModel(
          {@JsonKey(name: "status") required final String status,
          @JsonKey(name: "message") required final String message,
          @JsonKey(name: "product") final BarcodeProduct? product,
          @JsonKey(name: "barcode_weighted") final String? barcodeWeighted,
          @JsonKey(name: "scanned_quantity") final String? scannedQuantity,
          @JsonKey(name: "barcode") final String? barcode}) =
      _$BarcodeProcessModelImpl;

  factory _BarcodeProcessModel.fromJson(Map<String, dynamic> json) =
      _$BarcodeProcessModelImpl.fromJson;

  @override
  @JsonKey(name: "status")
  String get status;
  @override
  @JsonKey(name: "message")
  String get message;
  @override
  @JsonKey(name: "product")
  BarcodeProduct? get product;
  @override
  @JsonKey(name: "barcode_weighted")
  String? get barcodeWeighted;
  @override
  @JsonKey(name: "scanned_quantity")
  String? get scannedQuantity;
  @override
  @JsonKey(name: "barcode")
  String? get barcode;

  /// Create a copy of BarcodeProcessModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BarcodeProcessModelImplCopyWith<_$BarcodeProcessModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BarcodeProduct _$BarcodeProductFromJson(Map<String, dynamic> json) {
  return _BarcodeProduct.fromJson(json);
}

/// @nodoc
mixin _$BarcodeProduct {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "sku")
  String? get sku => throw _privateConstructorUsedError;
  @JsonKey(name: "barcode")
  String? get barcode => throw _privateConstructorUsedError;
  @JsonKey(name: "is_weighted")
  bool get isWeighted => throw _privateConstructorUsedError;
  @JsonKey(name: "type")
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: "type_label")
  String get typeLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "is_active")
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: "retail_selling_price")
  double get retailSellingPrice => throw _privateConstructorUsedError;
  @JsonKey(name: "retail_tax_rate")
  String? get retailTaxRate => throw _privateConstructorUsedError;
  @JsonKey(name: "retail_tax_rate_label")
  String? get retailTaxRateLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "retail_tax_rate_value")
  String? get retailTaxRateValue => throw _privateConstructorUsedError;
  @JsonKey(name: "retail_currency")
  String get retailCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: "retail_currency_label")
  String get retailCurrencyLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "unit_code")
  String? get unitCode => throw _privateConstructorUsedError;
  @JsonKey(name: "unit_code_label")
  String? get unitCodeLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "stock_quantity")
  double? get stockQuantity => throw _privateConstructorUsedError;
  @JsonKey(name: "variations")
  List<dynamic>? get variations => throw _privateConstructorUsedError;

  /// Serializes this BarcodeProduct to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BarcodeProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BarcodeProductCopyWith<BarcodeProduct> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BarcodeProductCopyWith<$Res> {
  factory $BarcodeProductCopyWith(
          BarcodeProduct value, $Res Function(BarcodeProduct) then) =
      _$BarcodeProductCopyWithImpl<$Res, BarcodeProduct>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "sku") String? sku,
      @JsonKey(name: "barcode") String? barcode,
      @JsonKey(name: "is_weighted") bool isWeighted,
      @JsonKey(name: "type") String type,
      @JsonKey(name: "type_label") String typeLabel,
      @JsonKey(name: "is_active") bool isActive,
      @JsonKey(name: "retail_selling_price") double retailSellingPrice,
      @JsonKey(name: "retail_tax_rate") String? retailTaxRate,
      @JsonKey(name: "retail_tax_rate_label") String? retailTaxRateLabel,
      @JsonKey(name: "retail_tax_rate_value") String? retailTaxRateValue,
      @JsonKey(name: "retail_currency") String retailCurrency,
      @JsonKey(name: "retail_currency_label") String retailCurrencyLabel,
      @JsonKey(name: "unit_code") String? unitCode,
      @JsonKey(name: "unit_code_label") String? unitCodeLabel,
      @JsonKey(name: "stock_quantity") double? stockQuantity,
      @JsonKey(name: "variations") List<dynamic>? variations});
}

/// @nodoc
class _$BarcodeProductCopyWithImpl<$Res, $Val extends BarcodeProduct>
    implements $BarcodeProductCopyWith<$Res> {
  _$BarcodeProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BarcodeProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? sku = freezed,
    Object? barcode = freezed,
    Object? isWeighted = null,
    Object? type = null,
    Object? typeLabel = null,
    Object? isActive = null,
    Object? retailSellingPrice = null,
    Object? retailTaxRate = freezed,
    Object? retailTaxRateLabel = freezed,
    Object? retailTaxRateValue = freezed,
    Object? retailCurrency = null,
    Object? retailCurrencyLabel = null,
    Object? unitCode = freezed,
    Object? unitCodeLabel = freezed,
    Object? stockQuantity = freezed,
    Object? variations = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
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
      isWeighted: null == isWeighted
          ? _value.isWeighted
          : isWeighted // ignore: cast_nullable_to_non_nullable
              as bool,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      typeLabel: null == typeLabel
          ? _value.typeLabel
          : typeLabel // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      retailSellingPrice: null == retailSellingPrice
          ? _value.retailSellingPrice
          : retailSellingPrice // ignore: cast_nullable_to_non_nullable
              as double,
      retailTaxRate: freezed == retailTaxRate
          ? _value.retailTaxRate
          : retailTaxRate // ignore: cast_nullable_to_non_nullable
              as String?,
      retailTaxRateLabel: freezed == retailTaxRateLabel
          ? _value.retailTaxRateLabel
          : retailTaxRateLabel // ignore: cast_nullable_to_non_nullable
              as String?,
      retailTaxRateValue: freezed == retailTaxRateValue
          ? _value.retailTaxRateValue
          : retailTaxRateValue // ignore: cast_nullable_to_non_nullable
              as String?,
      retailCurrency: null == retailCurrency
          ? _value.retailCurrency
          : retailCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      retailCurrencyLabel: null == retailCurrencyLabel
          ? _value.retailCurrencyLabel
          : retailCurrencyLabel // ignore: cast_nullable_to_non_nullable
              as String,
      unitCode: freezed == unitCode
          ? _value.unitCode
          : unitCode // ignore: cast_nullable_to_non_nullable
              as String?,
      unitCodeLabel: freezed == unitCodeLabel
          ? _value.unitCodeLabel
          : unitCodeLabel // ignore: cast_nullable_to_non_nullable
              as String?,
      stockQuantity: freezed == stockQuantity
          ? _value.stockQuantity
          : stockQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      variations: freezed == variations
          ? _value.variations
          : variations // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BarcodeProductImplCopyWith<$Res>
    implements $BarcodeProductCopyWith<$Res> {
  factory _$$BarcodeProductImplCopyWith(_$BarcodeProductImpl value,
          $Res Function(_$BarcodeProductImpl) then) =
      __$$BarcodeProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "sku") String? sku,
      @JsonKey(name: "barcode") String? barcode,
      @JsonKey(name: "is_weighted") bool isWeighted,
      @JsonKey(name: "type") String type,
      @JsonKey(name: "type_label") String typeLabel,
      @JsonKey(name: "is_active") bool isActive,
      @JsonKey(name: "retail_selling_price") double retailSellingPrice,
      @JsonKey(name: "retail_tax_rate") String? retailTaxRate,
      @JsonKey(name: "retail_tax_rate_label") String? retailTaxRateLabel,
      @JsonKey(name: "retail_tax_rate_value") String? retailTaxRateValue,
      @JsonKey(name: "retail_currency") String retailCurrency,
      @JsonKey(name: "retail_currency_label") String retailCurrencyLabel,
      @JsonKey(name: "unit_code") String? unitCode,
      @JsonKey(name: "unit_code_label") String? unitCodeLabel,
      @JsonKey(name: "stock_quantity") double? stockQuantity,
      @JsonKey(name: "variations") List<dynamic>? variations});
}

/// @nodoc
class __$$BarcodeProductImplCopyWithImpl<$Res>
    extends _$BarcodeProductCopyWithImpl<$Res, _$BarcodeProductImpl>
    implements _$$BarcodeProductImplCopyWith<$Res> {
  __$$BarcodeProductImplCopyWithImpl(
      _$BarcodeProductImpl _value, $Res Function(_$BarcodeProductImpl) _then)
      : super(_value, _then);

  /// Create a copy of BarcodeProduct
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? sku = freezed,
    Object? barcode = freezed,
    Object? isWeighted = null,
    Object? type = null,
    Object? typeLabel = null,
    Object? isActive = null,
    Object? retailSellingPrice = null,
    Object? retailTaxRate = freezed,
    Object? retailTaxRateLabel = freezed,
    Object? retailTaxRateValue = freezed,
    Object? retailCurrency = null,
    Object? retailCurrencyLabel = null,
    Object? unitCode = freezed,
    Object? unitCodeLabel = freezed,
    Object? stockQuantity = freezed,
    Object? variations = freezed,
  }) {
    return _then(_$BarcodeProductImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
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
      isWeighted: null == isWeighted
          ? _value.isWeighted
          : isWeighted // ignore: cast_nullable_to_non_nullable
              as bool,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      typeLabel: null == typeLabel
          ? _value.typeLabel
          : typeLabel // ignore: cast_nullable_to_non_nullable
              as String,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      retailSellingPrice: null == retailSellingPrice
          ? _value.retailSellingPrice
          : retailSellingPrice // ignore: cast_nullable_to_non_nullable
              as double,
      retailTaxRate: freezed == retailTaxRate
          ? _value.retailTaxRate
          : retailTaxRate // ignore: cast_nullable_to_non_nullable
              as String?,
      retailTaxRateLabel: freezed == retailTaxRateLabel
          ? _value.retailTaxRateLabel
          : retailTaxRateLabel // ignore: cast_nullable_to_non_nullable
              as String?,
      retailTaxRateValue: freezed == retailTaxRateValue
          ? _value.retailTaxRateValue
          : retailTaxRateValue // ignore: cast_nullable_to_non_nullable
              as String?,
      retailCurrency: null == retailCurrency
          ? _value.retailCurrency
          : retailCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      retailCurrencyLabel: null == retailCurrencyLabel
          ? _value.retailCurrencyLabel
          : retailCurrencyLabel // ignore: cast_nullable_to_non_nullable
              as String,
      unitCode: freezed == unitCode
          ? _value.unitCode
          : unitCode // ignore: cast_nullable_to_non_nullable
              as String?,
      unitCodeLabel: freezed == unitCodeLabel
          ? _value.unitCodeLabel
          : unitCodeLabel // ignore: cast_nullable_to_non_nullable
              as String?,
      stockQuantity: freezed == stockQuantity
          ? _value.stockQuantity
          : stockQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      variations: freezed == variations
          ? _value._variations
          : variations // ignore: cast_nullable_to_non_nullable
              as List<dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BarcodeProductImpl implements _BarcodeProduct {
  const _$BarcodeProductImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "sku") this.sku,
      @JsonKey(name: "barcode") this.barcode,
      @JsonKey(name: "is_weighted") required this.isWeighted,
      @JsonKey(name: "type") required this.type,
      @JsonKey(name: "type_label") required this.typeLabel,
      @JsonKey(name: "is_active") required this.isActive,
      @JsonKey(name: "retail_selling_price") required this.retailSellingPrice,
      @JsonKey(name: "retail_tax_rate") this.retailTaxRate,
      @JsonKey(name: "retail_tax_rate_label") this.retailTaxRateLabel,
      @JsonKey(name: "retail_tax_rate_value") this.retailTaxRateValue,
      @JsonKey(name: "retail_currency") required this.retailCurrency,
      @JsonKey(name: "retail_currency_label") required this.retailCurrencyLabel,
      @JsonKey(name: "unit_code") this.unitCode,
      @JsonKey(name: "unit_code_label") this.unitCodeLabel,
      @JsonKey(name: "stock_quantity") this.stockQuantity,
      @JsonKey(name: "variations") final List<dynamic>? variations})
      : _variations = variations;

  factory _$BarcodeProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$BarcodeProductImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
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
  @JsonKey(name: "is_weighted")
  final bool isWeighted;
  @override
  @JsonKey(name: "type")
  final String type;
  @override
  @JsonKey(name: "type_label")
  final String typeLabel;
  @override
  @JsonKey(name: "is_active")
  final bool isActive;
  @override
  @JsonKey(name: "retail_selling_price")
  final double retailSellingPrice;
  @override
  @JsonKey(name: "retail_tax_rate")
  final String? retailTaxRate;
  @override
  @JsonKey(name: "retail_tax_rate_label")
  final String? retailTaxRateLabel;
  @override
  @JsonKey(name: "retail_tax_rate_value")
  final String? retailTaxRateValue;
  @override
  @JsonKey(name: "retail_currency")
  final String retailCurrency;
  @override
  @JsonKey(name: "retail_currency_label")
  final String retailCurrencyLabel;
  @override
  @JsonKey(name: "unit_code")
  final String? unitCode;
  @override
  @JsonKey(name: "unit_code_label")
  final String? unitCodeLabel;
  @override
  @JsonKey(name: "stock_quantity")
  final double? stockQuantity;
  final List<dynamic>? _variations;
  @override
  @JsonKey(name: "variations")
  List<dynamic>? get variations {
    final value = _variations;
    if (value == null) return null;
    if (_variations is EqualUnmodifiableListView) return _variations;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'BarcodeProduct(id: $id, name: $name, sku: $sku, barcode: $barcode, isWeighted: $isWeighted, type: $type, typeLabel: $typeLabel, isActive: $isActive, retailSellingPrice: $retailSellingPrice, retailTaxRate: $retailTaxRate, retailTaxRateLabel: $retailTaxRateLabel, retailTaxRateValue: $retailTaxRateValue, retailCurrency: $retailCurrency, retailCurrencyLabel: $retailCurrencyLabel, unitCode: $unitCode, unitCodeLabel: $unitCodeLabel, stockQuantity: $stockQuantity, variations: $variations)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BarcodeProductImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.isWeighted, isWeighted) ||
                other.isWeighted == isWeighted) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.typeLabel, typeLabel) ||
                other.typeLabel == typeLabel) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.retailSellingPrice, retailSellingPrice) ||
                other.retailSellingPrice == retailSellingPrice) &&
            (identical(other.retailTaxRate, retailTaxRate) ||
                other.retailTaxRate == retailTaxRate) &&
            (identical(other.retailTaxRateLabel, retailTaxRateLabel) ||
                other.retailTaxRateLabel == retailTaxRateLabel) &&
            (identical(other.retailTaxRateValue, retailTaxRateValue) ||
                other.retailTaxRateValue == retailTaxRateValue) &&
            (identical(other.retailCurrency, retailCurrency) ||
                other.retailCurrency == retailCurrency) &&
            (identical(other.retailCurrencyLabel, retailCurrencyLabel) ||
                other.retailCurrencyLabel == retailCurrencyLabel) &&
            (identical(other.unitCode, unitCode) ||
                other.unitCode == unitCode) &&
            (identical(other.unitCodeLabel, unitCodeLabel) ||
                other.unitCodeLabel == unitCodeLabel) &&
            (identical(other.stockQuantity, stockQuantity) ||
                other.stockQuantity == stockQuantity) &&
            const DeepCollectionEquality()
                .equals(other._variations, _variations));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      sku,
      barcode,
      isWeighted,
      type,
      typeLabel,
      isActive,
      retailSellingPrice,
      retailTaxRate,
      retailTaxRateLabel,
      retailTaxRateValue,
      retailCurrency,
      retailCurrencyLabel,
      unitCode,
      unitCodeLabel,
      stockQuantity,
      const DeepCollectionEquality().hash(_variations));

  /// Create a copy of BarcodeProduct
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BarcodeProductImplCopyWith<_$BarcodeProductImpl> get copyWith =>
      __$$BarcodeProductImplCopyWithImpl<_$BarcodeProductImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BarcodeProductImplToJson(
      this,
    );
  }
}

abstract class _BarcodeProduct implements BarcodeProduct {
  const factory _BarcodeProduct(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "sku") final String? sku,
      @JsonKey(name: "barcode") final String? barcode,
      @JsonKey(name: "is_weighted") required final bool isWeighted,
      @JsonKey(name: "type") required final String type,
      @JsonKey(name: "type_label") required final String typeLabel,
      @JsonKey(name: "is_active") required final bool isActive,
      @JsonKey(name: "retail_selling_price")
      required final double retailSellingPrice,
      @JsonKey(name: "retail_tax_rate") final String? retailTaxRate,
      @JsonKey(name: "retail_tax_rate_label") final String? retailTaxRateLabel,
      @JsonKey(name: "retail_tax_rate_value") final String? retailTaxRateValue,
      @JsonKey(name: "retail_currency") required final String retailCurrency,
      @JsonKey(name: "retail_currency_label")
      required final String retailCurrencyLabel,
      @JsonKey(name: "unit_code") final String? unitCode,
      @JsonKey(name: "unit_code_label") final String? unitCodeLabel,
      @JsonKey(name: "stock_quantity") final double? stockQuantity,
      @JsonKey(name: "variations")
      final List<dynamic>? variations}) = _$BarcodeProductImpl;

  factory _BarcodeProduct.fromJson(Map<String, dynamic> json) =
      _$BarcodeProductImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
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
  @JsonKey(name: "is_weighted")
  bool get isWeighted;
  @override
  @JsonKey(name: "type")
  String get type;
  @override
  @JsonKey(name: "type_label")
  String get typeLabel;
  @override
  @JsonKey(name: "is_active")
  bool get isActive;
  @override
  @JsonKey(name: "retail_selling_price")
  double get retailSellingPrice;
  @override
  @JsonKey(name: "retail_tax_rate")
  String? get retailTaxRate;
  @override
  @JsonKey(name: "retail_tax_rate_label")
  String? get retailTaxRateLabel;
  @override
  @JsonKey(name: "retail_tax_rate_value")
  String? get retailTaxRateValue;
  @override
  @JsonKey(name: "retail_currency")
  String get retailCurrency;
  @override
  @JsonKey(name: "retail_currency_label")
  String get retailCurrencyLabel;
  @override
  @JsonKey(name: "unit_code")
  String? get unitCode;
  @override
  @JsonKey(name: "unit_code_label")
  String? get unitCodeLabel;
  @override
  @JsonKey(name: "stock_quantity")
  double? get stockQuantity;
  @override
  @JsonKey(name: "variations")
  List<dynamic>? get variations;

  /// Create a copy of BarcodeProduct
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BarcodeProductImplCopyWith<_$BarcodeProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
