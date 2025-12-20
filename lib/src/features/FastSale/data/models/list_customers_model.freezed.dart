// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_customers_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ListCustomersModel _$ListCustomersModelFromJson(Map<String, dynamic> json) {
  return _ListCustomersModel.fromJson(json);
}

/// @nodoc
mixin _$ListCustomersModel {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "full_name")
  String get fullName => throw _privateConstructorUsedError;
  @JsonKey(name: "balance")
  CustomerBalance get balance => throw _privateConstructorUsedError;
  @JsonKey(name: "type")
  String? get type => throw _privateConstructorUsedError;
  @JsonKey(name: "type_label")
  String? get typeLabel => throw _privateConstructorUsedError;

  /// Serializes this ListCustomersModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListCustomersModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListCustomersModelCopyWith<ListCustomersModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListCustomersModelCopyWith<$Res> {
  factory $ListCustomersModelCopyWith(
          ListCustomersModel value, $Res Function(ListCustomersModel) then) =
      _$ListCustomersModelCopyWithImpl<$Res, ListCustomersModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "full_name") String fullName,
      @JsonKey(name: "balance") CustomerBalance balance,
      @JsonKey(name: "type") String? type,
      @JsonKey(name: "type_label") String? typeLabel});

  $CustomerBalanceCopyWith<$Res> get balance;
}

/// @nodoc
class _$ListCustomersModelCopyWithImpl<$Res, $Val extends ListCustomersModel>
    implements $ListCustomersModelCopyWith<$Res> {
  _$ListCustomersModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListCustomersModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? balance = null,
    Object? type = freezed,
    Object? typeLabel = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as CustomerBalance,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      typeLabel: freezed == typeLabel
          ? _value.typeLabel
          : typeLabel // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of ListCustomersModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CustomerBalanceCopyWith<$Res> get balance {
    return $CustomerBalanceCopyWith<$Res>(_value.balance, (value) {
      return _then(_value.copyWith(balance: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ListCustomersModelImplCopyWith<$Res>
    implements $ListCustomersModelCopyWith<$Res> {
  factory _$$ListCustomersModelImplCopyWith(_$ListCustomersModelImpl value,
          $Res Function(_$ListCustomersModelImpl) then) =
      __$$ListCustomersModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "full_name") String fullName,
      @JsonKey(name: "balance") CustomerBalance balance,
      @JsonKey(name: "type") String? type,
      @JsonKey(name: "type_label") String? typeLabel});

  @override
  $CustomerBalanceCopyWith<$Res> get balance;
}

/// @nodoc
class __$$ListCustomersModelImplCopyWithImpl<$Res>
    extends _$ListCustomersModelCopyWithImpl<$Res, _$ListCustomersModelImpl>
    implements _$$ListCustomersModelImplCopyWith<$Res> {
  __$$ListCustomersModelImplCopyWithImpl(_$ListCustomersModelImpl _value,
      $Res Function(_$ListCustomersModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListCustomersModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fullName = null,
    Object? balance = null,
    Object? type = freezed,
    Object? typeLabel = freezed,
  }) {
    return _then(_$ListCustomersModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as CustomerBalance,
      type: freezed == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String?,
      typeLabel: freezed == typeLabel
          ? _value.typeLabel
          : typeLabel // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListCustomersModelImpl implements _ListCustomersModel {
  const _$ListCustomersModelImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "full_name") required this.fullName,
      @JsonKey(name: "balance") required this.balance,
      @JsonKey(name: "type") this.type,
      @JsonKey(name: "type_label") this.typeLabel});

  factory _$ListCustomersModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListCustomersModelImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "full_name")
  final String fullName;
  @override
  @JsonKey(name: "balance")
  final CustomerBalance balance;
  @override
  @JsonKey(name: "type")
  final String? type;
  @override
  @JsonKey(name: "type_label")
  final String? typeLabel;

  @override
  String toString() {
    return 'ListCustomersModel(id: $id, fullName: $fullName, balance: $balance, type: $type, typeLabel: $typeLabel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListCustomersModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.typeLabel, typeLabel) ||
                other.typeLabel == typeLabel));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, fullName, balance, type, typeLabel);

  /// Create a copy of ListCustomersModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListCustomersModelImplCopyWith<_$ListCustomersModelImpl> get copyWith =>
      __$$ListCustomersModelImplCopyWithImpl<_$ListCustomersModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListCustomersModelImplToJson(
      this,
    );
  }
}

abstract class _ListCustomersModel implements ListCustomersModel {
  const factory _ListCustomersModel(
          {@JsonKey(name: "id") required final int id,
          @JsonKey(name: "full_name") required final String fullName,
          @JsonKey(name: "balance") required final CustomerBalance balance,
          @JsonKey(name: "type") final String? type,
          @JsonKey(name: "type_label") final String? typeLabel}) =
      _$ListCustomersModelImpl;

  factory _ListCustomersModel.fromJson(Map<String, dynamic> json) =
      _$ListCustomersModelImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "full_name")
  String get fullName;
  @override
  @JsonKey(name: "balance")
  CustomerBalance get balance;
  @override
  @JsonKey(name: "type")
  String? get type;
  @override
  @JsonKey(name: "type_label")
  String? get typeLabel;

  /// Create a copy of ListCustomersModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListCustomersModelImplCopyWith<_$ListCustomersModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CustomerBalance _$CustomerBalanceFromJson(Map<String, dynamic> json) {
  return _CustomerBalance.fromJson(json);
}

/// @nodoc
mixin _$CustomerBalance {
  @JsonKey(name: "balance")
  dynamic get balance =>
      throw _privateConstructorUsedError; // int veya String olabilir
  @JsonKey(name: "currency")
  String get currency => throw _privateConstructorUsedError;

  /// Serializes this CustomerBalance to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CustomerBalance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CustomerBalanceCopyWith<CustomerBalance> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomerBalanceCopyWith<$Res> {
  factory $CustomerBalanceCopyWith(
          CustomerBalance value, $Res Function(CustomerBalance) then) =
      _$CustomerBalanceCopyWithImpl<$Res, CustomerBalance>;
  @useResult
  $Res call(
      {@JsonKey(name: "balance") dynamic balance,
      @JsonKey(name: "currency") String currency});
}

/// @nodoc
class _$CustomerBalanceCopyWithImpl<$Res, $Val extends CustomerBalance>
    implements $CustomerBalanceCopyWith<$Res> {
  _$CustomerBalanceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CustomerBalance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? balance = freezed,
    Object? currency = null,
  }) {
    return _then(_value.copyWith(
      balance: freezed == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as dynamic,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CustomerBalanceImplCopyWith<$Res>
    implements $CustomerBalanceCopyWith<$Res> {
  factory _$$CustomerBalanceImplCopyWith(_$CustomerBalanceImpl value,
          $Res Function(_$CustomerBalanceImpl) then) =
      __$$CustomerBalanceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "balance") dynamic balance,
      @JsonKey(name: "currency") String currency});
}

/// @nodoc
class __$$CustomerBalanceImplCopyWithImpl<$Res>
    extends _$CustomerBalanceCopyWithImpl<$Res, _$CustomerBalanceImpl>
    implements _$$CustomerBalanceImplCopyWith<$Res> {
  __$$CustomerBalanceImplCopyWithImpl(
      _$CustomerBalanceImpl _value, $Res Function(_$CustomerBalanceImpl) _then)
      : super(_value, _then);

  /// Create a copy of CustomerBalance
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? balance = freezed,
    Object? currency = null,
  }) {
    return _then(_$CustomerBalanceImpl(
      balance: freezed == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as dynamic,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomerBalanceImpl implements _CustomerBalance {
  const _$CustomerBalanceImpl(
      {@JsonKey(name: "balance") required this.balance,
      @JsonKey(name: "currency") required this.currency});

  factory _$CustomerBalanceImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomerBalanceImplFromJson(json);

  @override
  @JsonKey(name: "balance")
  final dynamic balance;
// int veya String olabilir
  @override
  @JsonKey(name: "currency")
  final String currency;

  @override
  String toString() {
    return 'CustomerBalance(balance: $balance, currency: $currency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomerBalanceImpl &&
            const DeepCollectionEquality().equals(other.balance, balance) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(balance), currency);

  /// Create a copy of CustomerBalance
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomerBalanceImplCopyWith<_$CustomerBalanceImpl> get copyWith =>
      __$$CustomerBalanceImplCopyWithImpl<_$CustomerBalanceImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomerBalanceImplToJson(
      this,
    );
  }
}

abstract class _CustomerBalance implements CustomerBalance {
  const factory _CustomerBalance(
          {@JsonKey(name: "balance") required final dynamic balance,
          @JsonKey(name: "currency") required final String currency}) =
      _$CustomerBalanceImpl;

  factory _CustomerBalance.fromJson(Map<String, dynamic> json) =
      _$CustomerBalanceImpl.fromJson;

  @override
  @JsonKey(name: "balance")
  dynamic get balance; // int veya String olabilir
  @override
  @JsonKey(name: "currency")
  String get currency;

  /// Create a copy of CustomerBalance
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomerBalanceImplCopyWith<_$CustomerBalanceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
