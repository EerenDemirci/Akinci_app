// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_retail_sales_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ListRetailSalesModel _$ListRetailSalesModelFromJson(Map<String, dynamic> json) {
  return _ListRetailSalesModel.fromJson(json);
}

/// @nodoc
mixin _$ListRetailSalesModel {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "company_id")
  int get companyId => throw _privateConstructorUsedError;
  @JsonKey(name: "branch_id")
  int get branchId => throw _privateConstructorUsedError;
  @JsonKey(name: "user_id")
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: "customer_id")
  int get customerId => throw _privateConstructorUsedError;
  @JsonKey(name: "sale_number")
  String get saleNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "sale_date")
  DateTime get saleDate => throw _privateConstructorUsedError;
  @JsonKey(name: "subtotal_amount")
  String get subtotalAmount => throw _privateConstructorUsedError;
  @JsonKey(name: "discount_amount")
  String get discountAmount => throw _privateConstructorUsedError;
  @JsonKey(name: "tax_amount")
  String get taxAmount => throw _privateConstructorUsedError;
  @JsonKey(name: "total_amount")
  String get totalAmount => throw _privateConstructorUsedError;
  @JsonKey(name: "currency")
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(name: "payment_status")
  String get paymentStatus => throw _privateConstructorUsedError;
  @JsonKey(name: "status")
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: "pending_order_slot")
  int? get pendingOrderSlot => throw _privateConstructorUsedError;
  @JsonKey(name: "notes")
  dynamic get notes => throw _privateConstructorUsedError;
  @JsonKey(name: "invoice_id")
  dynamic get invoiceId => throw _privateConstructorUsedError;
  @JsonKey(name: "eod_session_id")
  int? get eodSessionId => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "deleted_at")
  dynamic get deletedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "customer")
  Customer get customer => throw _privateConstructorUsedError;
  @JsonKey(name: "user")
  User get user => throw _privateConstructorUsedError;

  /// Serializes this ListRetailSalesModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListRetailSalesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListRetailSalesModelCopyWith<ListRetailSalesModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListRetailSalesModelCopyWith<$Res> {
  factory $ListRetailSalesModelCopyWith(ListRetailSalesModel value,
          $Res Function(ListRetailSalesModel) then) =
      _$ListRetailSalesModelCopyWithImpl<$Res, ListRetailSalesModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "company_id") int companyId,
      @JsonKey(name: "branch_id") int branchId,
      @JsonKey(name: "user_id") int userId,
      @JsonKey(name: "customer_id") int customerId,
      @JsonKey(name: "sale_number") String saleNumber,
      @JsonKey(name: "sale_date") DateTime saleDate,
      @JsonKey(name: "subtotal_amount") String subtotalAmount,
      @JsonKey(name: "discount_amount") String discountAmount,
      @JsonKey(name: "tax_amount") String taxAmount,
      @JsonKey(name: "total_amount") String totalAmount,
      @JsonKey(name: "currency") String currency,
      @JsonKey(name: "payment_status") String paymentStatus,
      @JsonKey(name: "status") String status,
      @JsonKey(name: "pending_order_slot") int? pendingOrderSlot,
      @JsonKey(name: "notes") dynamic notes,
      @JsonKey(name: "invoice_id") dynamic invoiceId,
      @JsonKey(name: "eod_session_id") int? eodSessionId,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "deleted_at") dynamic deletedAt,
      @JsonKey(name: "customer") Customer customer,
      @JsonKey(name: "user") User user});

  $CustomerCopyWith<$Res> get customer;
  $UserCopyWith<$Res> get user;
}

/// @nodoc
class _$ListRetailSalesModelCopyWithImpl<$Res,
        $Val extends ListRetailSalesModel>
    implements $ListRetailSalesModelCopyWith<$Res> {
  _$ListRetailSalesModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListRetailSalesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? companyId = null,
    Object? branchId = null,
    Object? userId = null,
    Object? customerId = null,
    Object? saleNumber = null,
    Object? saleDate = null,
    Object? subtotalAmount = null,
    Object? discountAmount = null,
    Object? taxAmount = null,
    Object? totalAmount = null,
    Object? currency = null,
    Object? paymentStatus = null,
    Object? status = null,
    Object? pendingOrderSlot = freezed,
    Object? notes = freezed,
    Object? invoiceId = freezed,
    Object? eodSessionId = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? deletedAt = freezed,
    Object? customer = null,
    Object? user = null,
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
      branchId: null == branchId
          ? _value.branchId
          : branchId // ignore: cast_nullable_to_non_nullable
              as int,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
      saleNumber: null == saleNumber
          ? _value.saleNumber
          : saleNumber // ignore: cast_nullable_to_non_nullable
              as String,
      saleDate: null == saleDate
          ? _value.saleDate
          : saleDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      subtotalAmount: null == subtotalAmount
          ? _value.subtotalAmount
          : subtotalAmount // ignore: cast_nullable_to_non_nullable
              as String,
      discountAmount: null == discountAmount
          ? _value.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as String,
      taxAmount: null == taxAmount
          ? _value.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as String,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as String,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      paymentStatus: null == paymentStatus
          ? _value.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      pendingOrderSlot: freezed == pendingOrderSlot
          ? _value.pendingOrderSlot
          : pendingOrderSlot // ignore: cast_nullable_to_non_nullable
              as int?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as dynamic,
      invoiceId: freezed == invoiceId
          ? _value.invoiceId
          : invoiceId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      eodSessionId: freezed == eodSessionId
          ? _value.eodSessionId
          : eodSessionId // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as dynamic,
      customer: null == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as Customer,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
    ) as $Val);
  }

  /// Create a copy of ListRetailSalesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CustomerCopyWith<$Res> get customer {
    return $CustomerCopyWith<$Res>(_value.customer, (value) {
      return _then(_value.copyWith(customer: value) as $Val);
    });
  }

  /// Create a copy of ListRetailSalesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res> get user {
    return $UserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ListRetailSalesModelImplCopyWith<$Res>
    implements $ListRetailSalesModelCopyWith<$Res> {
  factory _$$ListRetailSalesModelImplCopyWith(_$ListRetailSalesModelImpl value,
          $Res Function(_$ListRetailSalesModelImpl) then) =
      __$$ListRetailSalesModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "company_id") int companyId,
      @JsonKey(name: "branch_id") int branchId,
      @JsonKey(name: "user_id") int userId,
      @JsonKey(name: "customer_id") int customerId,
      @JsonKey(name: "sale_number") String saleNumber,
      @JsonKey(name: "sale_date") DateTime saleDate,
      @JsonKey(name: "subtotal_amount") String subtotalAmount,
      @JsonKey(name: "discount_amount") String discountAmount,
      @JsonKey(name: "tax_amount") String taxAmount,
      @JsonKey(name: "total_amount") String totalAmount,
      @JsonKey(name: "currency") String currency,
      @JsonKey(name: "payment_status") String paymentStatus,
      @JsonKey(name: "status") String status,
      @JsonKey(name: "pending_order_slot") int? pendingOrderSlot,
      @JsonKey(name: "notes") dynamic notes,
      @JsonKey(name: "invoice_id") dynamic invoiceId,
      @JsonKey(name: "eod_session_id") int? eodSessionId,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "deleted_at") dynamic deletedAt,
      @JsonKey(name: "customer") Customer customer,
      @JsonKey(name: "user") User user});

  @override
  $CustomerCopyWith<$Res> get customer;
  @override
  $UserCopyWith<$Res> get user;
}

/// @nodoc
class __$$ListRetailSalesModelImplCopyWithImpl<$Res>
    extends _$ListRetailSalesModelCopyWithImpl<$Res, _$ListRetailSalesModelImpl>
    implements _$$ListRetailSalesModelImplCopyWith<$Res> {
  __$$ListRetailSalesModelImplCopyWithImpl(_$ListRetailSalesModelImpl _value,
      $Res Function(_$ListRetailSalesModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListRetailSalesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? companyId = null,
    Object? branchId = null,
    Object? userId = null,
    Object? customerId = null,
    Object? saleNumber = null,
    Object? saleDate = null,
    Object? subtotalAmount = null,
    Object? discountAmount = null,
    Object? taxAmount = null,
    Object? totalAmount = null,
    Object? currency = null,
    Object? paymentStatus = null,
    Object? status = null,
    Object? pendingOrderSlot = freezed,
    Object? notes = freezed,
    Object? invoiceId = freezed,
    Object? eodSessionId = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? deletedAt = freezed,
    Object? customer = null,
    Object? user = null,
  }) {
    return _then(_$ListRetailSalesModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      companyId: null == companyId
          ? _value.companyId
          : companyId // ignore: cast_nullable_to_non_nullable
              as int,
      branchId: null == branchId
          ? _value.branchId
          : branchId // ignore: cast_nullable_to_non_nullable
              as int,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
      saleNumber: null == saleNumber
          ? _value.saleNumber
          : saleNumber // ignore: cast_nullable_to_non_nullable
              as String,
      saleDate: null == saleDate
          ? _value.saleDate
          : saleDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      subtotalAmount: null == subtotalAmount
          ? _value.subtotalAmount
          : subtotalAmount // ignore: cast_nullable_to_non_nullable
              as String,
      discountAmount: null == discountAmount
          ? _value.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as String,
      taxAmount: null == taxAmount
          ? _value.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as String,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as String,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      paymentStatus: null == paymentStatus
          ? _value.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      pendingOrderSlot: freezed == pendingOrderSlot
          ? _value.pendingOrderSlot
          : pendingOrderSlot // ignore: cast_nullable_to_non_nullable
              as int?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as dynamic,
      invoiceId: freezed == invoiceId
          ? _value.invoiceId
          : invoiceId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      eodSessionId: freezed == eodSessionId
          ? _value.eodSessionId
          : eodSessionId // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as dynamic,
      customer: null == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as Customer,
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListRetailSalesModelImpl implements _ListRetailSalesModel {
  const _$ListRetailSalesModelImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "company_id") required this.companyId,
      @JsonKey(name: "branch_id") required this.branchId,
      @JsonKey(name: "user_id") required this.userId,
      @JsonKey(name: "customer_id") required this.customerId,
      @JsonKey(name: "sale_number") required this.saleNumber,
      @JsonKey(name: "sale_date") required this.saleDate,
      @JsonKey(name: "subtotal_amount") required this.subtotalAmount,
      @JsonKey(name: "discount_amount") required this.discountAmount,
      @JsonKey(name: "tax_amount") required this.taxAmount,
      @JsonKey(name: "total_amount") required this.totalAmount,
      @JsonKey(name: "currency") required this.currency,
      @JsonKey(name: "payment_status") required this.paymentStatus,
      @JsonKey(name: "status") required this.status,
      @JsonKey(name: "pending_order_slot") this.pendingOrderSlot,
      @JsonKey(name: "notes") required this.notes,
      @JsonKey(name: "invoice_id") required this.invoiceId,
      @JsonKey(name: "eod_session_id") this.eodSessionId,
      @JsonKey(name: "created_at") required this.createdAt,
      @JsonKey(name: "updated_at") required this.updatedAt,
      @JsonKey(name: "deleted_at") required this.deletedAt,
      @JsonKey(name: "customer") required this.customer,
      @JsonKey(name: "user") required this.user});

  factory _$ListRetailSalesModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListRetailSalesModelImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "company_id")
  final int companyId;
  @override
  @JsonKey(name: "branch_id")
  final int branchId;
  @override
  @JsonKey(name: "user_id")
  final int userId;
  @override
  @JsonKey(name: "customer_id")
  final int customerId;
  @override
  @JsonKey(name: "sale_number")
  final String saleNumber;
  @override
  @JsonKey(name: "sale_date")
  final DateTime saleDate;
  @override
  @JsonKey(name: "subtotal_amount")
  final String subtotalAmount;
  @override
  @JsonKey(name: "discount_amount")
  final String discountAmount;
  @override
  @JsonKey(name: "tax_amount")
  final String taxAmount;
  @override
  @JsonKey(name: "total_amount")
  final String totalAmount;
  @override
  @JsonKey(name: "currency")
  final String currency;
  @override
  @JsonKey(name: "payment_status")
  final String paymentStatus;
  @override
  @JsonKey(name: "status")
  final String status;
  @override
  @JsonKey(name: "pending_order_slot")
  final int? pendingOrderSlot;
  @override
  @JsonKey(name: "notes")
  final dynamic notes;
  @override
  @JsonKey(name: "invoice_id")
  final dynamic invoiceId;
  @override
  @JsonKey(name: "eod_session_id")
  final int? eodSessionId;
  @override
  @JsonKey(name: "created_at")
  final DateTime createdAt;
  @override
  @JsonKey(name: "updated_at")
  final DateTime updatedAt;
  @override
  @JsonKey(name: "deleted_at")
  final dynamic deletedAt;
  @override
  @JsonKey(name: "customer")
  final Customer customer;
  @override
  @JsonKey(name: "user")
  final User user;

  @override
  String toString() {
    return 'ListRetailSalesModel(id: $id, companyId: $companyId, branchId: $branchId, userId: $userId, customerId: $customerId, saleNumber: $saleNumber, saleDate: $saleDate, subtotalAmount: $subtotalAmount, discountAmount: $discountAmount, taxAmount: $taxAmount, totalAmount: $totalAmount, currency: $currency, paymentStatus: $paymentStatus, status: $status, pendingOrderSlot: $pendingOrderSlot, notes: $notes, invoiceId: $invoiceId, eodSessionId: $eodSessionId, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt, customer: $customer, user: $user)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListRetailSalesModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.companyId, companyId) ||
                other.companyId == companyId) &&
            (identical(other.branchId, branchId) ||
                other.branchId == branchId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.saleNumber, saleNumber) ||
                other.saleNumber == saleNumber) &&
            (identical(other.saleDate, saleDate) ||
                other.saleDate == saleDate) &&
            (identical(other.subtotalAmount, subtotalAmount) ||
                other.subtotalAmount == subtotalAmount) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.paymentStatus, paymentStatus) ||
                other.paymentStatus == paymentStatus) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.pendingOrderSlot, pendingOrderSlot) ||
                other.pendingOrderSlot == pendingOrderSlot) &&
            const DeepCollectionEquality().equals(other.notes, notes) &&
            const DeepCollectionEquality().equals(other.invoiceId, invoiceId) &&
            (identical(other.eodSessionId, eodSessionId) ||
                other.eodSessionId == eodSessionId) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other.deletedAt, deletedAt) &&
            (identical(other.customer, customer) ||
                other.customer == customer) &&
            (identical(other.user, user) || other.user == user));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        companyId,
        branchId,
        userId,
        customerId,
        saleNumber,
        saleDate,
        subtotalAmount,
        discountAmount,
        taxAmount,
        totalAmount,
        currency,
        paymentStatus,
        status,
        pendingOrderSlot,
        const DeepCollectionEquality().hash(notes),
        const DeepCollectionEquality().hash(invoiceId),
        eodSessionId,
        createdAt,
        updatedAt,
        const DeepCollectionEquality().hash(deletedAt),
        customer,
        user
      ]);

  /// Create a copy of ListRetailSalesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListRetailSalesModelImplCopyWith<_$ListRetailSalesModelImpl>
      get copyWith =>
          __$$ListRetailSalesModelImplCopyWithImpl<_$ListRetailSalesModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListRetailSalesModelImplToJson(
      this,
    );
  }
}

abstract class _ListRetailSalesModel implements ListRetailSalesModel {
  const factory _ListRetailSalesModel(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "company_id") required final int companyId,
      @JsonKey(name: "branch_id") required final int branchId,
      @JsonKey(name: "user_id") required final int userId,
      @JsonKey(name: "customer_id") required final int customerId,
      @JsonKey(name: "sale_number") required final String saleNumber,
      @JsonKey(name: "sale_date") required final DateTime saleDate,
      @JsonKey(name: "subtotal_amount") required final String subtotalAmount,
      @JsonKey(name: "discount_amount") required final String discountAmount,
      @JsonKey(name: "tax_amount") required final String taxAmount,
      @JsonKey(name: "total_amount") required final String totalAmount,
      @JsonKey(name: "currency") required final String currency,
      @JsonKey(name: "payment_status") required final String paymentStatus,
      @JsonKey(name: "status") required final String status,
      @JsonKey(name: "pending_order_slot") final int? pendingOrderSlot,
      @JsonKey(name: "notes") required final dynamic notes,
      @JsonKey(name: "invoice_id") required final dynamic invoiceId,
      @JsonKey(name: "eod_session_id") final int? eodSessionId,
      @JsonKey(name: "created_at") required final DateTime createdAt,
      @JsonKey(name: "updated_at") required final DateTime updatedAt,
      @JsonKey(name: "deleted_at") required final dynamic deletedAt,
      @JsonKey(name: "customer") required final Customer customer,
      @JsonKey(name: "user")
      required final User user}) = _$ListRetailSalesModelImpl;

  factory _ListRetailSalesModel.fromJson(Map<String, dynamic> json) =
      _$ListRetailSalesModelImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "company_id")
  int get companyId;
  @override
  @JsonKey(name: "branch_id")
  int get branchId;
  @override
  @JsonKey(name: "user_id")
  int get userId;
  @override
  @JsonKey(name: "customer_id")
  int get customerId;
  @override
  @JsonKey(name: "sale_number")
  String get saleNumber;
  @override
  @JsonKey(name: "sale_date")
  DateTime get saleDate;
  @override
  @JsonKey(name: "subtotal_amount")
  String get subtotalAmount;
  @override
  @JsonKey(name: "discount_amount")
  String get discountAmount;
  @override
  @JsonKey(name: "tax_amount")
  String get taxAmount;
  @override
  @JsonKey(name: "total_amount")
  String get totalAmount;
  @override
  @JsonKey(name: "currency")
  String get currency;
  @override
  @JsonKey(name: "payment_status")
  String get paymentStatus;
  @override
  @JsonKey(name: "status")
  String get status;
  @override
  @JsonKey(name: "pending_order_slot")
  int? get pendingOrderSlot;
  @override
  @JsonKey(name: "notes")
  dynamic get notes;
  @override
  @JsonKey(name: "invoice_id")
  dynamic get invoiceId;
  @override
  @JsonKey(name: "eod_session_id")
  int? get eodSessionId;
  @override
  @JsonKey(name: "created_at")
  DateTime get createdAt;
  @override
  @JsonKey(name: "updated_at")
  DateTime get updatedAt;
  @override
  @JsonKey(name: "deleted_at")
  dynamic get deletedAt;
  @override
  @JsonKey(name: "customer")
  Customer get customer;
  @override
  @JsonKey(name: "user")
  User get user;

  /// Create a copy of ListRetailSalesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListRetailSalesModelImplCopyWith<_$ListRetailSalesModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Customer _$CustomerFromJson(Map<String, dynamic> json) {
  return _Customer.fromJson(json);
}

/// @nodoc
mixin _$Customer {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "company_id")
  int get companyId => throw _privateConstructorUsedError;
  @JsonKey(name: "branch_id")
  int get branchId => throw _privateConstructorUsedError;
  @JsonKey(name: "type")
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: "customer_legal_type")
  String get customerLegalType => throw _privateConstructorUsedError;
  @JsonKey(name: "trade_name")
  dynamic get tradeName => throw _privateConstructorUsedError;
  @JsonKey(name: "first_name")
  String? get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: "last_name")
  String? get lastName => throw _privateConstructorUsedError;
  @JsonKey(name: "identity_number")
  dynamic get identityNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "tax_number")
  dynamic get taxNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "tax_office")
  dynamic get taxOffice => throw _privateConstructorUsedError;
  @JsonKey(name: "currency_preference_for_calculations")
  String get currencyPreferenceForCalculations =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "email")
  dynamic get email => throw _privateConstructorUsedError;
  @JsonKey(name: "is_e_invoice_user")
  dynamic get isEInvoiceUser => throw _privateConstructorUsedError;
  @JsonKey(name: "alias")
  dynamic get alias => throw _privateConstructorUsedError;
  @JsonKey(name: "phone")
  dynamic get phone => throw _privateConstructorUsedError;
  @JsonKey(name: "fax")
  dynamic get fax => throw _privateConstructorUsedError;
  @JsonKey(name: "address")
  dynamic get address => throw _privateConstructorUsedError;
  @JsonKey(name: "city")
  dynamic get city => throw _privateConstructorUsedError;
  @JsonKey(name: "district")
  dynamic get district => throw _privateConstructorUsedError;
  @JsonKey(name: "country")
  String get country => throw _privateConstructorUsedError;
  @JsonKey(name: "postal_code")
  dynamic get postalCode => throw _privateConstructorUsedError;
  @JsonKey(name: "bank_accounts")
  dynamic get bankAccounts => throw _privateConstructorUsedError;
  @JsonKey(name: "authorized_persons")
  dynamic get authorizedPersons => throw _privateConstructorUsedError;
  @JsonKey(name: "salesman_id")
  dynamic get salesmanId => throw _privateConstructorUsedError;
  @JsonKey(name: "is_active")
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: "is_default_retail_customer")
  bool get isDefaultRetailCustomer => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "deleted_at")
  dynamic get deletedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "full_name")
  String get fullName => throw _privateConstructorUsedError;
  @JsonKey(name: "tax_or_identity_number")
  dynamic get taxOrIdentityNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "gib_alias")
  dynamic get gibAlias => throw _privateConstructorUsedError;

  /// Serializes this Customer to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Customer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CustomerCopyWith<Customer> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CustomerCopyWith<$Res> {
  factory $CustomerCopyWith(Customer value, $Res Function(Customer) then) =
      _$CustomerCopyWithImpl<$Res, Customer>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "company_id") int companyId,
      @JsonKey(name: "branch_id") int branchId,
      @JsonKey(name: "type") String type,
      @JsonKey(name: "customer_legal_type") String customerLegalType,
      @JsonKey(name: "trade_name") dynamic tradeName,
      @JsonKey(name: "first_name") String? firstName,
      @JsonKey(name: "last_name") String? lastName,
      @JsonKey(name: "identity_number") dynamic identityNumber,
      @JsonKey(name: "tax_number") dynamic taxNumber,
      @JsonKey(name: "tax_office") dynamic taxOffice,
      @JsonKey(name: "currency_preference_for_calculations")
      String currencyPreferenceForCalculations,
      @JsonKey(name: "email") dynamic email,
      @JsonKey(name: "is_e_invoice_user") dynamic isEInvoiceUser,
      @JsonKey(name: "alias") dynamic alias,
      @JsonKey(name: "phone") dynamic phone,
      @JsonKey(name: "fax") dynamic fax,
      @JsonKey(name: "address") dynamic address,
      @JsonKey(name: "city") dynamic city,
      @JsonKey(name: "district") dynamic district,
      @JsonKey(name: "country") String country,
      @JsonKey(name: "postal_code") dynamic postalCode,
      @JsonKey(name: "bank_accounts") dynamic bankAccounts,
      @JsonKey(name: "authorized_persons") dynamic authorizedPersons,
      @JsonKey(name: "salesman_id") dynamic salesmanId,
      @JsonKey(name: "is_active") bool isActive,
      @JsonKey(name: "is_default_retail_customer") bool isDefaultRetailCustomer,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "deleted_at") dynamic deletedAt,
      @JsonKey(name: "full_name") String fullName,
      @JsonKey(name: "tax_or_identity_number") dynamic taxOrIdentityNumber,
      @JsonKey(name: "gib_alias") dynamic gibAlias});
}

/// @nodoc
class _$CustomerCopyWithImpl<$Res, $Val extends Customer>
    implements $CustomerCopyWith<$Res> {
  _$CustomerCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Customer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? companyId = null,
    Object? branchId = null,
    Object? type = null,
    Object? customerLegalType = null,
    Object? tradeName = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? identityNumber = freezed,
    Object? taxNumber = freezed,
    Object? taxOffice = freezed,
    Object? currencyPreferenceForCalculations = null,
    Object? email = freezed,
    Object? isEInvoiceUser = freezed,
    Object? alias = freezed,
    Object? phone = freezed,
    Object? fax = freezed,
    Object? address = freezed,
    Object? city = freezed,
    Object? district = freezed,
    Object? country = null,
    Object? postalCode = freezed,
    Object? bankAccounts = freezed,
    Object? authorizedPersons = freezed,
    Object? salesmanId = freezed,
    Object? isActive = null,
    Object? isDefaultRetailCustomer = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? deletedAt = freezed,
    Object? fullName = null,
    Object? taxOrIdentityNumber = freezed,
    Object? gibAlias = freezed,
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
      branchId: null == branchId
          ? _value.branchId
          : branchId // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      customerLegalType: null == customerLegalType
          ? _value.customerLegalType
          : customerLegalType // ignore: cast_nullable_to_non_nullable
              as String,
      tradeName: freezed == tradeName
          ? _value.tradeName
          : tradeName // ignore: cast_nullable_to_non_nullable
              as dynamic,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      identityNumber: freezed == identityNumber
          ? _value.identityNumber
          : identityNumber // ignore: cast_nullable_to_non_nullable
              as dynamic,
      taxNumber: freezed == taxNumber
          ? _value.taxNumber
          : taxNumber // ignore: cast_nullable_to_non_nullable
              as dynamic,
      taxOffice: freezed == taxOffice
          ? _value.taxOffice
          : taxOffice // ignore: cast_nullable_to_non_nullable
              as dynamic,
      currencyPreferenceForCalculations: null ==
              currencyPreferenceForCalculations
          ? _value.currencyPreferenceForCalculations
          : currencyPreferenceForCalculations // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isEInvoiceUser: freezed == isEInvoiceUser
          ? _value.isEInvoiceUser
          : isEInvoiceUser // ignore: cast_nullable_to_non_nullable
              as dynamic,
      alias: freezed == alias
          ? _value.alias
          : alias // ignore: cast_nullable_to_non_nullable
              as dynamic,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as dynamic,
      fax: freezed == fax
          ? _value.fax
          : fax // ignore: cast_nullable_to_non_nullable
              as dynamic,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as dynamic,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as dynamic,
      district: freezed == district
          ? _value.district
          : district // ignore: cast_nullable_to_non_nullable
              as dynamic,
      country: null == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String,
      postalCode: freezed == postalCode
          ? _value.postalCode
          : postalCode // ignore: cast_nullable_to_non_nullable
              as dynamic,
      bankAccounts: freezed == bankAccounts
          ? _value.bankAccounts
          : bankAccounts // ignore: cast_nullable_to_non_nullable
              as dynamic,
      authorizedPersons: freezed == authorizedPersons
          ? _value.authorizedPersons
          : authorizedPersons // ignore: cast_nullable_to_non_nullable
              as dynamic,
      salesmanId: freezed == salesmanId
          ? _value.salesmanId
          : salesmanId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isDefaultRetailCustomer: null == isDefaultRetailCustomer
          ? _value.isDefaultRetailCustomer
          : isDefaultRetailCustomer // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as dynamic,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      taxOrIdentityNumber: freezed == taxOrIdentityNumber
          ? _value.taxOrIdentityNumber
          : taxOrIdentityNumber // ignore: cast_nullable_to_non_nullable
              as dynamic,
      gibAlias: freezed == gibAlias
          ? _value.gibAlias
          : gibAlias // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CustomerImplCopyWith<$Res>
    implements $CustomerCopyWith<$Res> {
  factory _$$CustomerImplCopyWith(
          _$CustomerImpl value, $Res Function(_$CustomerImpl) then) =
      __$$CustomerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "company_id") int companyId,
      @JsonKey(name: "branch_id") int branchId,
      @JsonKey(name: "type") String type,
      @JsonKey(name: "customer_legal_type") String customerLegalType,
      @JsonKey(name: "trade_name") dynamic tradeName,
      @JsonKey(name: "first_name") String? firstName,
      @JsonKey(name: "last_name") String? lastName,
      @JsonKey(name: "identity_number") dynamic identityNumber,
      @JsonKey(name: "tax_number") dynamic taxNumber,
      @JsonKey(name: "tax_office") dynamic taxOffice,
      @JsonKey(name: "currency_preference_for_calculations")
      String currencyPreferenceForCalculations,
      @JsonKey(name: "email") dynamic email,
      @JsonKey(name: "is_e_invoice_user") dynamic isEInvoiceUser,
      @JsonKey(name: "alias") dynamic alias,
      @JsonKey(name: "phone") dynamic phone,
      @JsonKey(name: "fax") dynamic fax,
      @JsonKey(name: "address") dynamic address,
      @JsonKey(name: "city") dynamic city,
      @JsonKey(name: "district") dynamic district,
      @JsonKey(name: "country") String country,
      @JsonKey(name: "postal_code") dynamic postalCode,
      @JsonKey(name: "bank_accounts") dynamic bankAccounts,
      @JsonKey(name: "authorized_persons") dynamic authorizedPersons,
      @JsonKey(name: "salesman_id") dynamic salesmanId,
      @JsonKey(name: "is_active") bool isActive,
      @JsonKey(name: "is_default_retail_customer") bool isDefaultRetailCustomer,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "deleted_at") dynamic deletedAt,
      @JsonKey(name: "full_name") String fullName,
      @JsonKey(name: "tax_or_identity_number") dynamic taxOrIdentityNumber,
      @JsonKey(name: "gib_alias") dynamic gibAlias});
}

/// @nodoc
class __$$CustomerImplCopyWithImpl<$Res>
    extends _$CustomerCopyWithImpl<$Res, _$CustomerImpl>
    implements _$$CustomerImplCopyWith<$Res> {
  __$$CustomerImplCopyWithImpl(
      _$CustomerImpl _value, $Res Function(_$CustomerImpl) _then)
      : super(_value, _then);

  /// Create a copy of Customer
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? companyId = null,
    Object? branchId = null,
    Object? type = null,
    Object? customerLegalType = null,
    Object? tradeName = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? identityNumber = freezed,
    Object? taxNumber = freezed,
    Object? taxOffice = freezed,
    Object? currencyPreferenceForCalculations = null,
    Object? email = freezed,
    Object? isEInvoiceUser = freezed,
    Object? alias = freezed,
    Object? phone = freezed,
    Object? fax = freezed,
    Object? address = freezed,
    Object? city = freezed,
    Object? district = freezed,
    Object? country = null,
    Object? postalCode = freezed,
    Object? bankAccounts = freezed,
    Object? authorizedPersons = freezed,
    Object? salesmanId = freezed,
    Object? isActive = null,
    Object? isDefaultRetailCustomer = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? deletedAt = freezed,
    Object? fullName = null,
    Object? taxOrIdentityNumber = freezed,
    Object? gibAlias = freezed,
  }) {
    return _then(_$CustomerImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      companyId: null == companyId
          ? _value.companyId
          : companyId // ignore: cast_nullable_to_non_nullable
              as int,
      branchId: null == branchId
          ? _value.branchId
          : branchId // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      customerLegalType: null == customerLegalType
          ? _value.customerLegalType
          : customerLegalType // ignore: cast_nullable_to_non_nullable
              as String,
      tradeName: freezed == tradeName
          ? _value.tradeName
          : tradeName // ignore: cast_nullable_to_non_nullable
              as dynamic,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      identityNumber: freezed == identityNumber
          ? _value.identityNumber
          : identityNumber // ignore: cast_nullable_to_non_nullable
              as dynamic,
      taxNumber: freezed == taxNumber
          ? _value.taxNumber
          : taxNumber // ignore: cast_nullable_to_non_nullable
              as dynamic,
      taxOffice: freezed == taxOffice
          ? _value.taxOffice
          : taxOffice // ignore: cast_nullable_to_non_nullable
              as dynamic,
      currencyPreferenceForCalculations: null ==
              currencyPreferenceForCalculations
          ? _value.currencyPreferenceForCalculations
          : currencyPreferenceForCalculations // ignore: cast_nullable_to_non_nullable
              as String,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isEInvoiceUser: freezed == isEInvoiceUser
          ? _value.isEInvoiceUser
          : isEInvoiceUser // ignore: cast_nullable_to_non_nullable
              as dynamic,
      alias: freezed == alias
          ? _value.alias
          : alias // ignore: cast_nullable_to_non_nullable
              as dynamic,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as dynamic,
      fax: freezed == fax
          ? _value.fax
          : fax // ignore: cast_nullable_to_non_nullable
              as dynamic,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as dynamic,
      city: freezed == city
          ? _value.city
          : city // ignore: cast_nullable_to_non_nullable
              as dynamic,
      district: freezed == district
          ? _value.district
          : district // ignore: cast_nullable_to_non_nullable
              as dynamic,
      country: null == country
          ? _value.country
          : country // ignore: cast_nullable_to_non_nullable
              as String,
      postalCode: freezed == postalCode
          ? _value.postalCode
          : postalCode // ignore: cast_nullable_to_non_nullable
              as dynamic,
      bankAccounts: freezed == bankAccounts
          ? _value.bankAccounts
          : bankAccounts // ignore: cast_nullable_to_non_nullable
              as dynamic,
      authorizedPersons: freezed == authorizedPersons
          ? _value.authorizedPersons
          : authorizedPersons // ignore: cast_nullable_to_non_nullable
              as dynamic,
      salesmanId: freezed == salesmanId
          ? _value.salesmanId
          : salesmanId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      isDefaultRetailCustomer: null == isDefaultRetailCustomer
          ? _value.isDefaultRetailCustomer
          : isDefaultRetailCustomer // ignore: cast_nullable_to_non_nullable
              as bool,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      deletedAt: freezed == deletedAt
          ? _value.deletedAt
          : deletedAt // ignore: cast_nullable_to_non_nullable
              as dynamic,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      taxOrIdentityNumber: freezed == taxOrIdentityNumber
          ? _value.taxOrIdentityNumber
          : taxOrIdentityNumber // ignore: cast_nullable_to_non_nullable
              as dynamic,
      gibAlias: freezed == gibAlias
          ? _value.gibAlias
          : gibAlias // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomerImpl implements _Customer {
  const _$CustomerImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "company_id") required this.companyId,
      @JsonKey(name: "branch_id") required this.branchId,
      @JsonKey(name: "type") required this.type,
      @JsonKey(name: "customer_legal_type") required this.customerLegalType,
      @JsonKey(name: "trade_name") required this.tradeName,
      @JsonKey(name: "first_name") this.firstName,
      @JsonKey(name: "last_name") this.lastName,
      @JsonKey(name: "identity_number") required this.identityNumber,
      @JsonKey(name: "tax_number") required this.taxNumber,
      @JsonKey(name: "tax_office") required this.taxOffice,
      @JsonKey(name: "currency_preference_for_calculations")
      required this.currencyPreferenceForCalculations,
      @JsonKey(name: "email") required this.email,
      @JsonKey(name: "is_e_invoice_user") required this.isEInvoiceUser,
      @JsonKey(name: "alias") required this.alias,
      @JsonKey(name: "phone") required this.phone,
      @JsonKey(name: "fax") required this.fax,
      @JsonKey(name: "address") required this.address,
      @JsonKey(name: "city") required this.city,
      @JsonKey(name: "district") required this.district,
      @JsonKey(name: "country") required this.country,
      @JsonKey(name: "postal_code") required this.postalCode,
      @JsonKey(name: "bank_accounts") required this.bankAccounts,
      @JsonKey(name: "authorized_persons") required this.authorizedPersons,
      @JsonKey(name: "salesman_id") required this.salesmanId,
      @JsonKey(name: "is_active") required this.isActive,
      @JsonKey(name: "is_default_retail_customer")
      required this.isDefaultRetailCustomer,
      @JsonKey(name: "created_at") required this.createdAt,
      @JsonKey(name: "updated_at") required this.updatedAt,
      @JsonKey(name: "deleted_at") required this.deletedAt,
      @JsonKey(name: "full_name") required this.fullName,
      @JsonKey(name: "tax_or_identity_number")
      required this.taxOrIdentityNumber,
      @JsonKey(name: "gib_alias") required this.gibAlias});

  factory _$CustomerImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomerImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "company_id")
  final int companyId;
  @override
  @JsonKey(name: "branch_id")
  final int branchId;
  @override
  @JsonKey(name: "type")
  final String type;
  @override
  @JsonKey(name: "customer_legal_type")
  final String customerLegalType;
  @override
  @JsonKey(name: "trade_name")
  final dynamic tradeName;
  @override
  @JsonKey(name: "first_name")
  final String? firstName;
  @override
  @JsonKey(name: "last_name")
  final String? lastName;
  @override
  @JsonKey(name: "identity_number")
  final dynamic identityNumber;
  @override
  @JsonKey(name: "tax_number")
  final dynamic taxNumber;
  @override
  @JsonKey(name: "tax_office")
  final dynamic taxOffice;
  @override
  @JsonKey(name: "currency_preference_for_calculations")
  final String currencyPreferenceForCalculations;
  @override
  @JsonKey(name: "email")
  final dynamic email;
  @override
  @JsonKey(name: "is_e_invoice_user")
  final dynamic isEInvoiceUser;
  @override
  @JsonKey(name: "alias")
  final dynamic alias;
  @override
  @JsonKey(name: "phone")
  final dynamic phone;
  @override
  @JsonKey(name: "fax")
  final dynamic fax;
  @override
  @JsonKey(name: "address")
  final dynamic address;
  @override
  @JsonKey(name: "city")
  final dynamic city;
  @override
  @JsonKey(name: "district")
  final dynamic district;
  @override
  @JsonKey(name: "country")
  final String country;
  @override
  @JsonKey(name: "postal_code")
  final dynamic postalCode;
  @override
  @JsonKey(name: "bank_accounts")
  final dynamic bankAccounts;
  @override
  @JsonKey(name: "authorized_persons")
  final dynamic authorizedPersons;
  @override
  @JsonKey(name: "salesman_id")
  final dynamic salesmanId;
  @override
  @JsonKey(name: "is_active")
  final bool isActive;
  @override
  @JsonKey(name: "is_default_retail_customer")
  final bool isDefaultRetailCustomer;
  @override
  @JsonKey(name: "created_at")
  final DateTime createdAt;
  @override
  @JsonKey(name: "updated_at")
  final DateTime updatedAt;
  @override
  @JsonKey(name: "deleted_at")
  final dynamic deletedAt;
  @override
  @JsonKey(name: "full_name")
  final String fullName;
  @override
  @JsonKey(name: "tax_or_identity_number")
  final dynamic taxOrIdentityNumber;
  @override
  @JsonKey(name: "gib_alias")
  final dynamic gibAlias;

  @override
  String toString() {
    return 'Customer(id: $id, companyId: $companyId, branchId: $branchId, type: $type, customerLegalType: $customerLegalType, tradeName: $tradeName, firstName: $firstName, lastName: $lastName, identityNumber: $identityNumber, taxNumber: $taxNumber, taxOffice: $taxOffice, currencyPreferenceForCalculations: $currencyPreferenceForCalculations, email: $email, isEInvoiceUser: $isEInvoiceUser, alias: $alias, phone: $phone, fax: $fax, address: $address, city: $city, district: $district, country: $country, postalCode: $postalCode, bankAccounts: $bankAccounts, authorizedPersons: $authorizedPersons, salesmanId: $salesmanId, isActive: $isActive, isDefaultRetailCustomer: $isDefaultRetailCustomer, createdAt: $createdAt, updatedAt: $updatedAt, deletedAt: $deletedAt, fullName: $fullName, taxOrIdentityNumber: $taxOrIdentityNumber, gibAlias: $gibAlias)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.companyId, companyId) ||
                other.companyId == companyId) &&
            (identical(other.branchId, branchId) ||
                other.branchId == branchId) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.customerLegalType, customerLegalType) ||
                other.customerLegalType == customerLegalType) &&
            const DeepCollectionEquality().equals(other.tradeName, tradeName) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            const DeepCollectionEquality()
                .equals(other.identityNumber, identityNumber) &&
            const DeepCollectionEquality().equals(other.taxNumber, taxNumber) &&
            const DeepCollectionEquality().equals(other.taxOffice, taxOffice) &&
            (identical(other.currencyPreferenceForCalculations,
                    currencyPreferenceForCalculations) ||
                other.currencyPreferenceForCalculations ==
                    currencyPreferenceForCalculations) &&
            const DeepCollectionEquality().equals(other.email, email) &&
            const DeepCollectionEquality()
                .equals(other.isEInvoiceUser, isEInvoiceUser) &&
            const DeepCollectionEquality().equals(other.alias, alias) &&
            const DeepCollectionEquality().equals(other.phone, phone) &&
            const DeepCollectionEquality().equals(other.fax, fax) &&
            const DeepCollectionEquality().equals(other.address, address) &&
            const DeepCollectionEquality().equals(other.city, city) &&
            const DeepCollectionEquality().equals(other.district, district) &&
            (identical(other.country, country) || other.country == country) &&
            const DeepCollectionEquality()
                .equals(other.postalCode, postalCode) &&
            const DeepCollectionEquality()
                .equals(other.bankAccounts, bankAccounts) &&
            const DeepCollectionEquality()
                .equals(other.authorizedPersons, authorizedPersons) &&
            const DeepCollectionEquality()
                .equals(other.salesmanId, salesmanId) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(
                    other.isDefaultRetailCustomer, isDefaultRetailCustomer) ||
                other.isDefaultRetailCustomer == isDefaultRetailCustomer) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other.deletedAt, deletedAt) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            const DeepCollectionEquality()
                .equals(other.taxOrIdentityNumber, taxOrIdentityNumber) &&
            const DeepCollectionEquality().equals(other.gibAlias, gibAlias));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        companyId,
        branchId,
        type,
        customerLegalType,
        const DeepCollectionEquality().hash(tradeName),
        firstName,
        lastName,
        const DeepCollectionEquality().hash(identityNumber),
        const DeepCollectionEquality().hash(taxNumber),
        const DeepCollectionEquality().hash(taxOffice),
        currencyPreferenceForCalculations,
        const DeepCollectionEquality().hash(email),
        const DeepCollectionEquality().hash(isEInvoiceUser),
        const DeepCollectionEquality().hash(alias),
        const DeepCollectionEquality().hash(phone),
        const DeepCollectionEquality().hash(fax),
        const DeepCollectionEquality().hash(address),
        const DeepCollectionEquality().hash(city),
        const DeepCollectionEquality().hash(district),
        country,
        const DeepCollectionEquality().hash(postalCode),
        const DeepCollectionEquality().hash(bankAccounts),
        const DeepCollectionEquality().hash(authorizedPersons),
        const DeepCollectionEquality().hash(salesmanId),
        isActive,
        isDefaultRetailCustomer,
        createdAt,
        updatedAt,
        const DeepCollectionEquality().hash(deletedAt),
        fullName,
        const DeepCollectionEquality().hash(taxOrIdentityNumber),
        const DeepCollectionEquality().hash(gibAlias)
      ]);

  /// Create a copy of Customer
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CustomerImplCopyWith<_$CustomerImpl> get copyWith =>
      __$$CustomerImplCopyWithImpl<_$CustomerImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CustomerImplToJson(
      this,
    );
  }
}

abstract class _Customer implements Customer {
  const factory _Customer(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "company_id") required final int companyId,
      @JsonKey(name: "branch_id") required final int branchId,
      @JsonKey(name: "type") required final String type,
      @JsonKey(name: "customer_legal_type")
      required final String customerLegalType,
      @JsonKey(name: "trade_name") required final dynamic tradeName,
      @JsonKey(name: "first_name") final String? firstName,
      @JsonKey(name: "last_name") final String? lastName,
      @JsonKey(name: "identity_number") required final dynamic identityNumber,
      @JsonKey(name: "tax_number") required final dynamic taxNumber,
      @JsonKey(name: "tax_office") required final dynamic taxOffice,
      @JsonKey(name: "currency_preference_for_calculations")
      required final String currencyPreferenceForCalculations,
      @JsonKey(name: "email") required final dynamic email,
      @JsonKey(name: "is_e_invoice_user") required final dynamic isEInvoiceUser,
      @JsonKey(name: "alias") required final dynamic alias,
      @JsonKey(name: "phone") required final dynamic phone,
      @JsonKey(name: "fax") required final dynamic fax,
      @JsonKey(name: "address") required final dynamic address,
      @JsonKey(name: "city") required final dynamic city,
      @JsonKey(name: "district") required final dynamic district,
      @JsonKey(name: "country") required final String country,
      @JsonKey(name: "postal_code") required final dynamic postalCode,
      @JsonKey(name: "bank_accounts") required final dynamic bankAccounts,
      @JsonKey(name: "authorized_persons")
      required final dynamic authorizedPersons,
      @JsonKey(name: "salesman_id") required final dynamic salesmanId,
      @JsonKey(name: "is_active") required final bool isActive,
      @JsonKey(name: "is_default_retail_customer")
      required final bool isDefaultRetailCustomer,
      @JsonKey(name: "created_at") required final DateTime createdAt,
      @JsonKey(name: "updated_at") required final DateTime updatedAt,
      @JsonKey(name: "deleted_at") required final dynamic deletedAt,
      @JsonKey(name: "full_name") required final String fullName,
      @JsonKey(name: "tax_or_identity_number")
      required final dynamic taxOrIdentityNumber,
      @JsonKey(name: "gib_alias")
      required final dynamic gibAlias}) = _$CustomerImpl;

  factory _Customer.fromJson(Map<String, dynamic> json) =
      _$CustomerImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "company_id")
  int get companyId;
  @override
  @JsonKey(name: "branch_id")
  int get branchId;
  @override
  @JsonKey(name: "type")
  String get type;
  @override
  @JsonKey(name: "customer_legal_type")
  String get customerLegalType;
  @override
  @JsonKey(name: "trade_name")
  dynamic get tradeName;
  @override
  @JsonKey(name: "first_name")
  String? get firstName;
  @override
  @JsonKey(name: "last_name")
  String? get lastName;
  @override
  @JsonKey(name: "identity_number")
  dynamic get identityNumber;
  @override
  @JsonKey(name: "tax_number")
  dynamic get taxNumber;
  @override
  @JsonKey(name: "tax_office")
  dynamic get taxOffice;
  @override
  @JsonKey(name: "currency_preference_for_calculations")
  String get currencyPreferenceForCalculations;
  @override
  @JsonKey(name: "email")
  dynamic get email;
  @override
  @JsonKey(name: "is_e_invoice_user")
  dynamic get isEInvoiceUser;
  @override
  @JsonKey(name: "alias")
  dynamic get alias;
  @override
  @JsonKey(name: "phone")
  dynamic get phone;
  @override
  @JsonKey(name: "fax")
  dynamic get fax;
  @override
  @JsonKey(name: "address")
  dynamic get address;
  @override
  @JsonKey(name: "city")
  dynamic get city;
  @override
  @JsonKey(name: "district")
  dynamic get district;
  @override
  @JsonKey(name: "country")
  String get country;
  @override
  @JsonKey(name: "postal_code")
  dynamic get postalCode;
  @override
  @JsonKey(name: "bank_accounts")
  dynamic get bankAccounts;
  @override
  @JsonKey(name: "authorized_persons")
  dynamic get authorizedPersons;
  @override
  @JsonKey(name: "salesman_id")
  dynamic get salesmanId;
  @override
  @JsonKey(name: "is_active")
  bool get isActive;
  @override
  @JsonKey(name: "is_default_retail_customer")
  bool get isDefaultRetailCustomer;
  @override
  @JsonKey(name: "created_at")
  DateTime get createdAt;
  @override
  @JsonKey(name: "updated_at")
  DateTime get updatedAt;
  @override
  @JsonKey(name: "deleted_at")
  dynamic get deletedAt;
  @override
  @JsonKey(name: "full_name")
  String get fullName;
  @override
  @JsonKey(name: "tax_or_identity_number")
  dynamic get taxOrIdentityNumber;
  @override
  @JsonKey(name: "gib_alias")
  dynamic get gibAlias;

  /// Create a copy of Customer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomerImplCopyWith<_$CustomerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "email")
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: "email_verified_at")
  dynamic get emailVerifiedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "phone_number")
  dynamic get phoneNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "technical_support_access")
  int get technicalSupportAccess => throw _privateConstructorUsedError;
  @JsonKey(name: "avatar_path")
  dynamic get avatarPath => throw _privateConstructorUsedError;
  @JsonKey(name: "company_id")
  dynamic get companyId => throw _privateConstructorUsedError;
  @JsonKey(name: "paytr_user_token")
  dynamic get paytrUserToken => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "avatar_url")
  String get avatarUrl => throw _privateConstructorUsedError;

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "email") String email,
      @JsonKey(name: "email_verified_at") dynamic emailVerifiedAt,
      @JsonKey(name: "phone_number") dynamic phoneNumber,
      @JsonKey(name: "technical_support_access") int technicalSupportAccess,
      @JsonKey(name: "avatar_path") dynamic avatarPath,
      @JsonKey(name: "company_id") dynamic companyId,
      @JsonKey(name: "paytr_user_token") dynamic paytrUserToken,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "avatar_url") String avatarUrl});
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? emailVerifiedAt = freezed,
    Object? phoneNumber = freezed,
    Object? technicalSupportAccess = null,
    Object? avatarPath = freezed,
    Object? companyId = freezed,
    Object? paytrUserToken = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? avatarUrl = null,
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
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      emailVerifiedAt: freezed == emailVerifiedAt
          ? _value.emailVerifiedAt
          : emailVerifiedAt // ignore: cast_nullable_to_non_nullable
              as dynamic,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as dynamic,
      technicalSupportAccess: null == technicalSupportAccess
          ? _value.technicalSupportAccess
          : technicalSupportAccess // ignore: cast_nullable_to_non_nullable
              as int,
      avatarPath: freezed == avatarPath
          ? _value.avatarPath
          : avatarPath // ignore: cast_nullable_to_non_nullable
              as dynamic,
      companyId: freezed == companyId
          ? _value.companyId
          : companyId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      paytrUserToken: freezed == paytrUserToken
          ? _value.paytrUserToken
          : paytrUserToken // ignore: cast_nullable_to_non_nullable
              as dynamic,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      avatarUrl: null == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
          _$UserImpl value, $Res Function(_$UserImpl) then) =
      __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "email") String email,
      @JsonKey(name: "email_verified_at") dynamic emailVerifiedAt,
      @JsonKey(name: "phone_number") dynamic phoneNumber,
      @JsonKey(name: "technical_support_access") int technicalSupportAccess,
      @JsonKey(name: "avatar_path") dynamic avatarPath,
      @JsonKey(name: "company_id") dynamic companyId,
      @JsonKey(name: "paytr_user_token") dynamic paytrUserToken,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "avatar_url") String avatarUrl});
}

/// @nodoc
class __$$UserImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserImpl>
    implements _$$UserImplCopyWith<$Res> {
  __$$UserImplCopyWithImpl(_$UserImpl _value, $Res Function(_$UserImpl) _then)
      : super(_value, _then);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? emailVerifiedAt = freezed,
    Object? phoneNumber = freezed,
    Object? technicalSupportAccess = null,
    Object? avatarPath = freezed,
    Object? companyId = freezed,
    Object? paytrUserToken = freezed,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? avatarUrl = null,
  }) {
    return _then(_$UserImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      emailVerifiedAt: freezed == emailVerifiedAt
          ? _value.emailVerifiedAt
          : emailVerifiedAt // ignore: cast_nullable_to_non_nullable
              as dynamic,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as dynamic,
      technicalSupportAccess: null == technicalSupportAccess
          ? _value.technicalSupportAccess
          : technicalSupportAccess // ignore: cast_nullable_to_non_nullable
              as int,
      avatarPath: freezed == avatarPath
          ? _value.avatarPath
          : avatarPath // ignore: cast_nullable_to_non_nullable
              as dynamic,
      companyId: freezed == companyId
          ? _value.companyId
          : companyId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      paytrUserToken: freezed == paytrUserToken
          ? _value.paytrUserToken
          : paytrUserToken // ignore: cast_nullable_to_non_nullable
              as dynamic,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      avatarUrl: null == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserImpl implements _User {
  const _$UserImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "email") required this.email,
      @JsonKey(name: "email_verified_at") required this.emailVerifiedAt,
      @JsonKey(name: "phone_number") required this.phoneNumber,
      @JsonKey(name: "technical_support_access")
      required this.technicalSupportAccess,
      @JsonKey(name: "avatar_path") required this.avatarPath,
      @JsonKey(name: "company_id") required this.companyId,
      @JsonKey(name: "paytr_user_token") required this.paytrUserToken,
      @JsonKey(name: "created_at") required this.createdAt,
      @JsonKey(name: "updated_at") required this.updatedAt,
      @JsonKey(name: "avatar_url") required this.avatarUrl});

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "email")
  final String email;
  @override
  @JsonKey(name: "email_verified_at")
  final dynamic emailVerifiedAt;
  @override
  @JsonKey(name: "phone_number")
  final dynamic phoneNumber;
  @override
  @JsonKey(name: "technical_support_access")
  final int technicalSupportAccess;
  @override
  @JsonKey(name: "avatar_path")
  final dynamic avatarPath;
  @override
  @JsonKey(name: "company_id")
  final dynamic companyId;
  @override
  @JsonKey(name: "paytr_user_token")
  final dynamic paytrUserToken;
  @override
  @JsonKey(name: "created_at")
  final DateTime createdAt;
  @override
  @JsonKey(name: "updated_at")
  final DateTime updatedAt;
  @override
  @JsonKey(name: "avatar_url")
  final String avatarUrl;

  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email, emailVerifiedAt: $emailVerifiedAt, phoneNumber: $phoneNumber, technicalSupportAccess: $technicalSupportAccess, avatarPath: $avatarPath, companyId: $companyId, paytrUserToken: $paytrUserToken, createdAt: $createdAt, updatedAt: $updatedAt, avatarUrl: $avatarUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            const DeepCollectionEquality()
                .equals(other.emailVerifiedAt, emailVerifiedAt) &&
            const DeepCollectionEquality()
                .equals(other.phoneNumber, phoneNumber) &&
            (identical(other.technicalSupportAccess, technicalSupportAccess) ||
                other.technicalSupportAccess == technicalSupportAccess) &&
            const DeepCollectionEquality()
                .equals(other.avatarPath, avatarPath) &&
            const DeepCollectionEquality().equals(other.companyId, companyId) &&
            const DeepCollectionEquality()
                .equals(other.paytrUserToken, paytrUserToken) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      email,
      const DeepCollectionEquality().hash(emailVerifiedAt),
      const DeepCollectionEquality().hash(phoneNumber),
      technicalSupportAccess,
      const DeepCollectionEquality().hash(avatarPath),
      const DeepCollectionEquality().hash(companyId),
      const DeepCollectionEquality().hash(paytrUserToken),
      createdAt,
      updatedAt,
      avatarUrl);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      __$$UserImplCopyWithImpl<_$UserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserImplToJson(
      this,
    );
  }
}

abstract class _User implements User {
  const factory _User(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "email") required final String email,
      @JsonKey(name: "email_verified_at")
      required final dynamic emailVerifiedAt,
      @JsonKey(name: "phone_number") required final dynamic phoneNumber,
      @JsonKey(name: "technical_support_access")
      required final int technicalSupportAccess,
      @JsonKey(name: "avatar_path") required final dynamic avatarPath,
      @JsonKey(name: "company_id") required final dynamic companyId,
      @JsonKey(name: "paytr_user_token") required final dynamic paytrUserToken,
      @JsonKey(name: "created_at") required final DateTime createdAt,
      @JsonKey(name: "updated_at") required final DateTime updatedAt,
      @JsonKey(name: "avatar_url")
      required final String avatarUrl}) = _$UserImpl;

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "email")
  String get email;
  @override
  @JsonKey(name: "email_verified_at")
  dynamic get emailVerifiedAt;
  @override
  @JsonKey(name: "phone_number")
  dynamic get phoneNumber;
  @override
  @JsonKey(name: "technical_support_access")
  int get technicalSupportAccess;
  @override
  @JsonKey(name: "avatar_path")
  dynamic get avatarPath;
  @override
  @JsonKey(name: "company_id")
  dynamic get companyId;
  @override
  @JsonKey(name: "paytr_user_token")
  dynamic get paytrUserToken;
  @override
  @JsonKey(name: "created_at")
  DateTime get createdAt;
  @override
  @JsonKey(name: "updated_at")
  DateTime get updatedAt;
  @override
  @JsonKey(name: "avatar_url")
  String get avatarUrl;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Meta _$MetaFromJson(Map<String, dynamic> json) {
  return _Meta.fromJson(json);
}

/// @nodoc
mixin _$Meta {
  @JsonKey(name: "searchableColumns")
  List<String> get searchableColumns => throw _privateConstructorUsedError;
  @JsonKey(name: "sortableColumns")
  List<String> get sortableColumns => throw _privateConstructorUsedError;
  @JsonKey(name: "filters")
  List<dynamic> get filters => throw _privateConstructorUsedError;
  @JsonKey(name: "availableFilters")
  List<AvailableFilter> get availableFilters =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "exportables")
  List<dynamic> get exportables => throw _privateConstructorUsedError;
  @JsonKey(name: "aggregations")
  dynamic get aggregations => throw _privateConstructorUsedError;
  @JsonKey(name: "scoutEnabled")
  bool get scoutEnabled => throw _privateConstructorUsedError;
  @JsonKey(name: "current_page")
  int get currentPage => throw _privateConstructorUsedError;
  @JsonKey(name: "last_page")
  int get lastPage => throw _privateConstructorUsedError;
  @JsonKey(name: "total")
  int get total => throw _privateConstructorUsedError;
  @JsonKey(name: "per_page")
  int get perPage => throw _privateConstructorUsedError;
  @JsonKey(name: "from")
  int? get from => throw _privateConstructorUsedError;
  @JsonKey(name: "to")
  int? get to => throw _privateConstructorUsedError;
  @JsonKey(name: "total_pages")
  int get totalPages => throw _privateConstructorUsedError;
  @JsonKey(name: "per_page_options")
  List<int> get perPageOptions => throw _privateConstructorUsedError;
  @JsonKey(name: "prefix")
  String get prefix => throw _privateConstructorUsedError;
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
      {@JsonKey(name: "searchableColumns") List<String> searchableColumns,
      @JsonKey(name: "sortableColumns") List<String> sortableColumns,
      @JsonKey(name: "filters") List<dynamic> filters,
      @JsonKey(name: "availableFilters") List<AvailableFilter> availableFilters,
      @JsonKey(name: "exportables") List<dynamic> exportables,
      @JsonKey(name: "aggregations") dynamic aggregations,
      @JsonKey(name: "scoutEnabled") bool scoutEnabled,
      @JsonKey(name: "current_page") int currentPage,
      @JsonKey(name: "last_page") int lastPage,
      @JsonKey(name: "total") int total,
      @JsonKey(name: "per_page") int perPage,
      @JsonKey(name: "from") int? from,
      @JsonKey(name: "to") int? to,
      @JsonKey(name: "total_pages") int totalPages,
      @JsonKey(name: "per_page_options") List<int> perPageOptions,
      @JsonKey(name: "prefix") String prefix,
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
    Object? searchableColumns = null,
    Object? sortableColumns = null,
    Object? filters = null,
    Object? availableFilters = null,
    Object? exportables = null,
    Object? aggregations = freezed,
    Object? scoutEnabled = null,
    Object? currentPage = null,
    Object? lastPage = null,
    Object? total = null,
    Object? perPage = null,
    Object? from = freezed,
    Object? to = freezed,
    Object? totalPages = null,
    Object? perPageOptions = null,
    Object? prefix = null,
    Object? debounceDelay = null,
  }) {
    return _then(_value.copyWith(
      searchableColumns: null == searchableColumns
          ? _value.searchableColumns
          : searchableColumns // ignore: cast_nullable_to_non_nullable
              as List<String>,
      sortableColumns: null == sortableColumns
          ? _value.sortableColumns
          : sortableColumns // ignore: cast_nullable_to_non_nullable
              as List<String>,
      filters: null == filters
          ? _value.filters
          : filters // ignore: cast_nullable_to_non_nullable
              as List<dynamic>,
      availableFilters: null == availableFilters
          ? _value.availableFilters
          : availableFilters // ignore: cast_nullable_to_non_nullable
              as List<AvailableFilter>,
      exportables: null == exportables
          ? _value.exportables
          : exportables // ignore: cast_nullable_to_non_nullable
              as List<dynamic>,
      aggregations: freezed == aggregations
          ? _value.aggregations
          : aggregations // ignore: cast_nullable_to_non_nullable
              as dynamic,
      scoutEnabled: null == scoutEnabled
          ? _value.scoutEnabled
          : scoutEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      lastPage: null == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      perPage: null == perPage
          ? _value.perPage
          : perPage // ignore: cast_nullable_to_non_nullable
              as int,
      from: freezed == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as int?,
      to: freezed == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      perPageOptions: null == perPageOptions
          ? _value.perPageOptions
          : perPageOptions // ignore: cast_nullable_to_non_nullable
              as List<int>,
      prefix: null == prefix
          ? _value.prefix
          : prefix // ignore: cast_nullable_to_non_nullable
              as String,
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
      {@JsonKey(name: "searchableColumns") List<String> searchableColumns,
      @JsonKey(name: "sortableColumns") List<String> sortableColumns,
      @JsonKey(name: "filters") List<dynamic> filters,
      @JsonKey(name: "availableFilters") List<AvailableFilter> availableFilters,
      @JsonKey(name: "exportables") List<dynamic> exportables,
      @JsonKey(name: "aggregations") dynamic aggregations,
      @JsonKey(name: "scoutEnabled") bool scoutEnabled,
      @JsonKey(name: "current_page") int currentPage,
      @JsonKey(name: "last_page") int lastPage,
      @JsonKey(name: "total") int total,
      @JsonKey(name: "per_page") int perPage,
      @JsonKey(name: "from") int? from,
      @JsonKey(name: "to") int? to,
      @JsonKey(name: "total_pages") int totalPages,
      @JsonKey(name: "per_page_options") List<int> perPageOptions,
      @JsonKey(name: "prefix") String prefix,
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
    Object? searchableColumns = null,
    Object? sortableColumns = null,
    Object? filters = null,
    Object? availableFilters = null,
    Object? exportables = null,
    Object? aggregations = freezed,
    Object? scoutEnabled = null,
    Object? currentPage = null,
    Object? lastPage = null,
    Object? total = null,
    Object? perPage = null,
    Object? from = freezed,
    Object? to = freezed,
    Object? totalPages = null,
    Object? perPageOptions = null,
    Object? prefix = null,
    Object? debounceDelay = null,
  }) {
    return _then(_$MetaImpl(
      searchableColumns: null == searchableColumns
          ? _value._searchableColumns
          : searchableColumns // ignore: cast_nullable_to_non_nullable
              as List<String>,
      sortableColumns: null == sortableColumns
          ? _value._sortableColumns
          : sortableColumns // ignore: cast_nullable_to_non_nullable
              as List<String>,
      filters: null == filters
          ? _value._filters
          : filters // ignore: cast_nullable_to_non_nullable
              as List<dynamic>,
      availableFilters: null == availableFilters
          ? _value._availableFilters
          : availableFilters // ignore: cast_nullable_to_non_nullable
              as List<AvailableFilter>,
      exportables: null == exportables
          ? _value._exportables
          : exportables // ignore: cast_nullable_to_non_nullable
              as List<dynamic>,
      aggregations: freezed == aggregations
          ? _value.aggregations
          : aggregations // ignore: cast_nullable_to_non_nullable
              as dynamic,
      scoutEnabled: null == scoutEnabled
          ? _value.scoutEnabled
          : scoutEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      lastPage: null == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      perPage: null == perPage
          ? _value.perPage
          : perPage // ignore: cast_nullable_to_non_nullable
              as int,
      from: freezed == from
          ? _value.from
          : from // ignore: cast_nullable_to_non_nullable
              as int?,
      to: freezed == to
          ? _value.to
          : to // ignore: cast_nullable_to_non_nullable
              as int?,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      perPageOptions: null == perPageOptions
          ? _value._perPageOptions
          : perPageOptions // ignore: cast_nullable_to_non_nullable
              as List<int>,
      prefix: null == prefix
          ? _value.prefix
          : prefix // ignore: cast_nullable_to_non_nullable
              as String,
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
      required final List<String> searchableColumns,
      @JsonKey(name: "sortableColumns")
      required final List<String> sortableColumns,
      @JsonKey(name: "filters") required final List<dynamic> filters,
      @JsonKey(name: "availableFilters")
      required final List<AvailableFilter> availableFilters,
      @JsonKey(name: "exportables") required final List<dynamic> exportables,
      @JsonKey(name: "aggregations") required this.aggregations,
      @JsonKey(name: "scoutEnabled") required this.scoutEnabled,
      @JsonKey(name: "current_page") required this.currentPage,
      @JsonKey(name: "last_page") required this.lastPage,
      @JsonKey(name: "total") required this.total,
      @JsonKey(name: "per_page") required this.perPage,
      @JsonKey(name: "from") this.from,
      @JsonKey(name: "to") this.to,
      @JsonKey(name: "total_pages") required this.totalPages,
      @JsonKey(name: "per_page_options")
      required final List<int> perPageOptions,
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

  final List<String> _searchableColumns;
  @override
  @JsonKey(name: "searchableColumns")
  List<String> get searchableColumns {
    if (_searchableColumns is EqualUnmodifiableListView)
      return _searchableColumns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_searchableColumns);
  }

  final List<String> _sortableColumns;
  @override
  @JsonKey(name: "sortableColumns")
  List<String> get sortableColumns {
    if (_sortableColumns is EqualUnmodifiableListView) return _sortableColumns;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_sortableColumns);
  }

  final List<dynamic> _filters;
  @override
  @JsonKey(name: "filters")
  List<dynamic> get filters {
    if (_filters is EqualUnmodifiableListView) return _filters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_filters);
  }

  final List<AvailableFilter> _availableFilters;
  @override
  @JsonKey(name: "availableFilters")
  List<AvailableFilter> get availableFilters {
    if (_availableFilters is EqualUnmodifiableListView)
      return _availableFilters;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_availableFilters);
  }

  final List<dynamic> _exportables;
  @override
  @JsonKey(name: "exportables")
  List<dynamic> get exportables {
    if (_exportables is EqualUnmodifiableListView) return _exportables;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_exportables);
  }

  @override
  @JsonKey(name: "aggregations")
  final dynamic aggregations;
  @override
  @JsonKey(name: "scoutEnabled")
  final bool scoutEnabled;
  @override
  @JsonKey(name: "current_page")
  final int currentPage;
  @override
  @JsonKey(name: "last_page")
  final int lastPage;
  @override
  @JsonKey(name: "total")
  final int total;
  @override
  @JsonKey(name: "per_page")
  final int perPage;
  @override
  @JsonKey(name: "from")
  final int? from;
  @override
  @JsonKey(name: "to")
  final int? to;
  @override
  @JsonKey(name: "total_pages")
  final int totalPages;
  final List<int> _perPageOptions;
  @override
  @JsonKey(name: "per_page_options")
  List<int> get perPageOptions {
    if (_perPageOptions is EqualUnmodifiableListView) return _perPageOptions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_perPageOptions);
  }

  @override
  @JsonKey(name: "prefix")
  final String prefix;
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
      required final List<String> searchableColumns,
      @JsonKey(name: "sortableColumns")
      required final List<String> sortableColumns,
      @JsonKey(name: "filters") required final List<dynamic> filters,
      @JsonKey(name: "availableFilters")
      required final List<AvailableFilter> availableFilters,
      @JsonKey(name: "exportables") required final List<dynamic> exportables,
      @JsonKey(name: "aggregations") required final dynamic aggregations,
      @JsonKey(name: "scoutEnabled") required final bool scoutEnabled,
      @JsonKey(name: "current_page") required final int currentPage,
      @JsonKey(name: "last_page") required final int lastPage,
      @JsonKey(name: "total") required final int total,
      @JsonKey(name: "per_page") required final int perPage,
      @JsonKey(name: "from") final int? from,
      @JsonKey(name: "to") final int? to,
      @JsonKey(name: "total_pages") required final int totalPages,
      @JsonKey(name: "per_page_options")
      required final List<int> perPageOptions,
      @JsonKey(name: "prefix") required final String prefix,
      @JsonKey(name: "debounceDelay")
      required final int debounceDelay}) = _$MetaImpl;

  factory _Meta.fromJson(Map<String, dynamic> json) = _$MetaImpl.fromJson;

  @override
  @JsonKey(name: "searchableColumns")
  List<String> get searchableColumns;
  @override
  @JsonKey(name: "sortableColumns")
  List<String> get sortableColumns;
  @override
  @JsonKey(name: "filters")
  List<dynamic> get filters;
  @override
  @JsonKey(name: "availableFilters")
  List<AvailableFilter> get availableFilters;
  @override
  @JsonKey(name: "exportables")
  List<dynamic> get exportables;
  @override
  @JsonKey(name: "aggregations")
  dynamic get aggregations;
  @override
  @JsonKey(name: "scoutEnabled")
  bool get scoutEnabled;
  @override
  @JsonKey(name: "current_page")
  int get currentPage;
  @override
  @JsonKey(name: "last_page")
  int get lastPage;
  @override
  @JsonKey(name: "total")
  int get total;
  @override
  @JsonKey(name: "per_page")
  int get perPage;
  @override
  @JsonKey(name: "from")
  int? get from;
  @override
  @JsonKey(name: "to")
  int? get to;
  @override
  @JsonKey(name: "total_pages")
  int get totalPages;
  @override
  @JsonKey(name: "per_page_options")
  List<int> get perPageOptions;
  @override
  @JsonKey(name: "prefix")
  String get prefix;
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
  List<Option> get options => throw _privateConstructorUsedError;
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
      @JsonKey(name: "options") List<Option> options,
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
              as List<Option>,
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
      @JsonKey(name: "options") List<Option> options,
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
              as List<Option>,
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
      @JsonKey(name: "options") required final List<Option> options,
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
  final List<Option> _options;
  @override
  @JsonKey(name: "options")
  List<Option> get options {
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
      @JsonKey(name: "options") required final List<Option> options,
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
  List<Option> get options;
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

Option _$OptionFromJson(Map<String, dynamic> json) {
  return _Option.fromJson(json);
}

/// @nodoc
mixin _$Option {
  @JsonKey(name: "value")
  String get value => throw _privateConstructorUsedError;
  @JsonKey(name: "label")
  String get label => throw _privateConstructorUsedError;

  /// Serializes this Option to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Option
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OptionCopyWith<Option> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OptionCopyWith<$Res> {
  factory $OptionCopyWith(Option value, $Res Function(Option) then) =
      _$OptionCopyWithImpl<$Res, Option>;
  @useResult
  $Res call(
      {@JsonKey(name: "value") String value,
      @JsonKey(name: "label") String label});
}

/// @nodoc
class _$OptionCopyWithImpl<$Res, $Val extends Option>
    implements $OptionCopyWith<$Res> {
  _$OptionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Option
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
  }) {
    return _then(_value.copyWith(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OptionImplCopyWith<$Res> implements $OptionCopyWith<$Res> {
  factory _$$OptionImplCopyWith(
          _$OptionImpl value, $Res Function(_$OptionImpl) then) =
      __$$OptionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "value") String value,
      @JsonKey(name: "label") String label});
}

/// @nodoc
class __$$OptionImplCopyWithImpl<$Res>
    extends _$OptionCopyWithImpl<$Res, _$OptionImpl>
    implements _$$OptionImplCopyWith<$Res> {
  __$$OptionImplCopyWithImpl(
      _$OptionImpl _value, $Res Function(_$OptionImpl) _then)
      : super(_value, _then);

  /// Create a copy of Option
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? value = null,
    Object? label = null,
  }) {
    return _then(_$OptionImpl(
      value: null == value
          ? _value.value
          : value // ignore: cast_nullable_to_non_nullable
              as String,
      label: null == label
          ? _value.label
          : label // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OptionImpl implements _Option {
  const _$OptionImpl(
      {@JsonKey(name: "value") required this.value,
      @JsonKey(name: "label") required this.label});

  factory _$OptionImpl.fromJson(Map<String, dynamic> json) =>
      _$$OptionImplFromJson(json);

  @override
  @JsonKey(name: "value")
  final String value;
  @override
  @JsonKey(name: "label")
  final String label;

  @override
  String toString() {
    return 'Option(value: $value, label: $label)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OptionImpl &&
            (identical(other.value, value) || other.value == value) &&
            (identical(other.label, label) || other.label == label));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, value, label);

  /// Create a copy of Option
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OptionImplCopyWith<_$OptionImpl> get copyWith =>
      __$$OptionImplCopyWithImpl<_$OptionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OptionImplToJson(
      this,
    );
  }
}

abstract class _Option implements Option {
  const factory _Option(
      {@JsonKey(name: "value") required final String value,
      @JsonKey(name: "label") required final String label}) = _$OptionImpl;

  factory _Option.fromJson(Map<String, dynamic> json) = _$OptionImpl.fromJson;

  @override
  @JsonKey(name: "value")
  String get value;
  @override
  @JsonKey(name: "label")
  String get label;

  /// Create a copy of Option
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OptionImplCopyWith<_$OptionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
