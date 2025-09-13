// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'retail_sales_detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RetailSalesDetailModel _$RetailSalesDetailModelFromJson(
    Map<String, dynamic> json) {
  return _RetailSalesDetailModel.fromJson(json);
}

/// @nodoc
mixin _$RetailSalesDetailModel {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "company_id")
  int get companyId => throw _privateConstructorUsedError;
  @JsonKey(name: "branch_id")
  int get branchId => throw _privateConstructorUsedError;
  @JsonKey(name: "user_id")
  int get userId => throw _privateConstructorUsedError;
  @JsonKey(name: "user")
  DataUser get user => throw _privateConstructorUsedError;
  @JsonKey(name: "customer_id")
  int get customerId => throw _privateConstructorUsedError;
  @JsonKey(name: "customer")
  Customer get customer => throw _privateConstructorUsedError;
  @JsonKey(name: "sale_number")
  String get saleNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "sale_date")
  DateTime get saleDate => throw _privateConstructorUsedError;
  @JsonKey(name: "formatted_sale_date")
  String get formattedSaleDate => throw _privateConstructorUsedError;
  @JsonKey(name: "subtotal_amount")
  int get subtotalAmount => throw _privateConstructorUsedError;
  @JsonKey(name: "total_discount_exclusive")
  int get totalDiscountExclusive => throw _privateConstructorUsedError;
  @JsonKey(name: "total_discount_inclusive")
  int get totalDiscountInclusive => throw _privateConstructorUsedError;
  @JsonKey(name: "tax_amount")
  int get taxAmount => throw _privateConstructorUsedError;
  @JsonKey(name: "total_amount")
  int get totalAmount => throw _privateConstructorUsedError;
  @JsonKey(name: "currency")
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(name: "currency_label")
  String get currencyLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "currency_symbol")
  String get currencySymbol => throw _privateConstructorUsedError;
  @JsonKey(name: "payment_status")
  String get paymentStatus => throw _privateConstructorUsedError;
  @JsonKey(name: "payment_status_label")
  String get paymentStatusLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "status")
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: "status_label")
  String get statusLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "notes")
  dynamic get notes => throw _privateConstructorUsedError;
  @JsonKey(name: "invoice_id")
  dynamic get invoiceId => throw _privateConstructorUsedError;
  @JsonKey(name: "items")
  List<Item> get items => throw _privateConstructorUsedError;
  @JsonKey(name: "financial_transactions")
  List<FinancialTransaction> get financialTransactions =>
      throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this RetailSalesDetailModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RetailSalesDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RetailSalesDetailModelCopyWith<RetailSalesDetailModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RetailSalesDetailModelCopyWith<$Res> {
  factory $RetailSalesDetailModelCopyWith(RetailSalesDetailModel value,
          $Res Function(RetailSalesDetailModel) then) =
      _$RetailSalesDetailModelCopyWithImpl<$Res, RetailSalesDetailModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "company_id") int companyId,
      @JsonKey(name: "branch_id") int branchId,
      @JsonKey(name: "user_id") int userId,
      @JsonKey(name: "user") DataUser user,
      @JsonKey(name: "customer_id") int customerId,
      @JsonKey(name: "customer") Customer customer,
      @JsonKey(name: "sale_number") String saleNumber,
      @JsonKey(name: "sale_date") DateTime saleDate,
      @JsonKey(name: "formatted_sale_date") String formattedSaleDate,
      @JsonKey(name: "subtotal_amount") int subtotalAmount,
      @JsonKey(name: "total_discount_exclusive") int totalDiscountExclusive,
      @JsonKey(name: "total_discount_inclusive") int totalDiscountInclusive,
      @JsonKey(name: "tax_amount") int taxAmount,
      @JsonKey(name: "total_amount") int totalAmount,
      @JsonKey(name: "currency") String currency,
      @JsonKey(name: "currency_label") String currencyLabel,
      @JsonKey(name: "currency_symbol") String currencySymbol,
      @JsonKey(name: "payment_status") String paymentStatus,
      @JsonKey(name: "payment_status_label") String paymentStatusLabel,
      @JsonKey(name: "status") String status,
      @JsonKey(name: "status_label") String statusLabel,
      @JsonKey(name: "notes") dynamic notes,
      @JsonKey(name: "invoice_id") dynamic invoiceId,
      @JsonKey(name: "items") List<Item> items,
      @JsonKey(name: "financial_transactions")
      List<FinancialTransaction> financialTransactions,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt});

  $DataUserCopyWith<$Res> get user;
  $CustomerCopyWith<$Res> get customer;
}

/// @nodoc
class _$RetailSalesDetailModelCopyWithImpl<$Res,
        $Val extends RetailSalesDetailModel>
    implements $RetailSalesDetailModelCopyWith<$Res> {
  _$RetailSalesDetailModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RetailSalesDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? companyId = null,
    Object? branchId = null,
    Object? userId = null,
    Object? user = null,
    Object? customerId = null,
    Object? customer = null,
    Object? saleNumber = null,
    Object? saleDate = null,
    Object? formattedSaleDate = null,
    Object? subtotalAmount = null,
    Object? totalDiscountExclusive = null,
    Object? totalDiscountInclusive = null,
    Object? taxAmount = null,
    Object? totalAmount = null,
    Object? currency = null,
    Object? currencyLabel = null,
    Object? currencySymbol = null,
    Object? paymentStatus = null,
    Object? paymentStatusLabel = null,
    Object? status = null,
    Object? statusLabel = null,
    Object? notes = freezed,
    Object? invoiceId = freezed,
    Object? items = null,
    Object? financialTransactions = null,
    Object? createdAt = null,
    Object? updatedAt = null,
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
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as DataUser,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
      customer: null == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as Customer,
      saleNumber: null == saleNumber
          ? _value.saleNumber
          : saleNumber // ignore: cast_nullable_to_non_nullable
              as String,
      saleDate: null == saleDate
          ? _value.saleDate
          : saleDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      formattedSaleDate: null == formattedSaleDate
          ? _value.formattedSaleDate
          : formattedSaleDate // ignore: cast_nullable_to_non_nullable
              as String,
      subtotalAmount: null == subtotalAmount
          ? _value.subtotalAmount
          : subtotalAmount // ignore: cast_nullable_to_non_nullable
              as int,
      totalDiscountExclusive: null == totalDiscountExclusive
          ? _value.totalDiscountExclusive
          : totalDiscountExclusive // ignore: cast_nullable_to_non_nullable
              as int,
      totalDiscountInclusive: null == totalDiscountInclusive
          ? _value.totalDiscountInclusive
          : totalDiscountInclusive // ignore: cast_nullable_to_non_nullable
              as int,
      taxAmount: null == taxAmount
          ? _value.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as int,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as int,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      currencyLabel: null == currencyLabel
          ? _value.currencyLabel
          : currencyLabel // ignore: cast_nullable_to_non_nullable
              as String,
      currencySymbol: null == currencySymbol
          ? _value.currencySymbol
          : currencySymbol // ignore: cast_nullable_to_non_nullable
              as String,
      paymentStatus: null == paymentStatus
          ? _value.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as String,
      paymentStatusLabel: null == paymentStatusLabel
          ? _value.paymentStatusLabel
          : paymentStatusLabel // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      statusLabel: null == statusLabel
          ? _value.statusLabel
          : statusLabel // ignore: cast_nullable_to_non_nullable
              as String,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as dynamic,
      invoiceId: freezed == invoiceId
          ? _value.invoiceId
          : invoiceId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<Item>,
      financialTransactions: null == financialTransactions
          ? _value.financialTransactions
          : financialTransactions // ignore: cast_nullable_to_non_nullable
              as List<FinancialTransaction>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }

  /// Create a copy of RetailSalesDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DataUserCopyWith<$Res> get user {
    return $DataUserCopyWith<$Res>(_value.user, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }

  /// Create a copy of RetailSalesDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CustomerCopyWith<$Res> get customer {
    return $CustomerCopyWith<$Res>(_value.customer, (value) {
      return _then(_value.copyWith(customer: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RetailSalesDetailModelImplCopyWith<$Res>
    implements $RetailSalesDetailModelCopyWith<$Res> {
  factory _$$RetailSalesDetailModelImplCopyWith(
          _$RetailSalesDetailModelImpl value,
          $Res Function(_$RetailSalesDetailModelImpl) then) =
      __$$RetailSalesDetailModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "company_id") int companyId,
      @JsonKey(name: "branch_id") int branchId,
      @JsonKey(name: "user_id") int userId,
      @JsonKey(name: "user") DataUser user,
      @JsonKey(name: "customer_id") int customerId,
      @JsonKey(name: "customer") Customer customer,
      @JsonKey(name: "sale_number") String saleNumber,
      @JsonKey(name: "sale_date") DateTime saleDate,
      @JsonKey(name: "formatted_sale_date") String formattedSaleDate,
      @JsonKey(name: "subtotal_amount") int subtotalAmount,
      @JsonKey(name: "total_discount_exclusive") int totalDiscountExclusive,
      @JsonKey(name: "total_discount_inclusive") int totalDiscountInclusive,
      @JsonKey(name: "tax_amount") int taxAmount,
      @JsonKey(name: "total_amount") int totalAmount,
      @JsonKey(name: "currency") String currency,
      @JsonKey(name: "currency_label") String currencyLabel,
      @JsonKey(name: "currency_symbol") String currencySymbol,
      @JsonKey(name: "payment_status") String paymentStatus,
      @JsonKey(name: "payment_status_label") String paymentStatusLabel,
      @JsonKey(name: "status") String status,
      @JsonKey(name: "status_label") String statusLabel,
      @JsonKey(name: "notes") dynamic notes,
      @JsonKey(name: "invoice_id") dynamic invoiceId,
      @JsonKey(name: "items") List<Item> items,
      @JsonKey(name: "financial_transactions")
      List<FinancialTransaction> financialTransactions,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt});

  @override
  $DataUserCopyWith<$Res> get user;
  @override
  $CustomerCopyWith<$Res> get customer;
}

/// @nodoc
class __$$RetailSalesDetailModelImplCopyWithImpl<$Res>
    extends _$RetailSalesDetailModelCopyWithImpl<$Res,
        _$RetailSalesDetailModelImpl>
    implements _$$RetailSalesDetailModelImplCopyWith<$Res> {
  __$$RetailSalesDetailModelImplCopyWithImpl(
      _$RetailSalesDetailModelImpl _value,
      $Res Function(_$RetailSalesDetailModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RetailSalesDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? companyId = null,
    Object? branchId = null,
    Object? userId = null,
    Object? user = null,
    Object? customerId = null,
    Object? customer = null,
    Object? saleNumber = null,
    Object? saleDate = null,
    Object? formattedSaleDate = null,
    Object? subtotalAmount = null,
    Object? totalDiscountExclusive = null,
    Object? totalDiscountInclusive = null,
    Object? taxAmount = null,
    Object? totalAmount = null,
    Object? currency = null,
    Object? currencyLabel = null,
    Object? currencySymbol = null,
    Object? paymentStatus = null,
    Object? paymentStatusLabel = null,
    Object? status = null,
    Object? statusLabel = null,
    Object? notes = freezed,
    Object? invoiceId = freezed,
    Object? items = null,
    Object? financialTransactions = null,
    Object? createdAt = null,
    Object? updatedAt = null,
  }) {
    return _then(_$RetailSalesDetailModelImpl(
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
      user: null == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as DataUser,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
      customer: null == customer
          ? _value.customer
          : customer // ignore: cast_nullable_to_non_nullable
              as Customer,
      saleNumber: null == saleNumber
          ? _value.saleNumber
          : saleNumber // ignore: cast_nullable_to_non_nullable
              as String,
      saleDate: null == saleDate
          ? _value.saleDate
          : saleDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      formattedSaleDate: null == formattedSaleDate
          ? _value.formattedSaleDate
          : formattedSaleDate // ignore: cast_nullable_to_non_nullable
              as String,
      subtotalAmount: null == subtotalAmount
          ? _value.subtotalAmount
          : subtotalAmount // ignore: cast_nullable_to_non_nullable
              as int,
      totalDiscountExclusive: null == totalDiscountExclusive
          ? _value.totalDiscountExclusive
          : totalDiscountExclusive // ignore: cast_nullable_to_non_nullable
              as int,
      totalDiscountInclusive: null == totalDiscountInclusive
          ? _value.totalDiscountInclusive
          : totalDiscountInclusive // ignore: cast_nullable_to_non_nullable
              as int,
      taxAmount: null == taxAmount
          ? _value.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as int,
      totalAmount: null == totalAmount
          ? _value.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as int,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      currencyLabel: null == currencyLabel
          ? _value.currencyLabel
          : currencyLabel // ignore: cast_nullable_to_non_nullable
              as String,
      currencySymbol: null == currencySymbol
          ? _value.currencySymbol
          : currencySymbol // ignore: cast_nullable_to_non_nullable
              as String,
      paymentStatus: null == paymentStatus
          ? _value.paymentStatus
          : paymentStatus // ignore: cast_nullable_to_non_nullable
              as String,
      paymentStatusLabel: null == paymentStatusLabel
          ? _value.paymentStatusLabel
          : paymentStatusLabel // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      statusLabel: null == statusLabel
          ? _value.statusLabel
          : statusLabel // ignore: cast_nullable_to_non_nullable
              as String,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as dynamic,
      invoiceId: freezed == invoiceId
          ? _value.invoiceId
          : invoiceId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<Item>,
      financialTransactions: null == financialTransactions
          ? _value._financialTransactions
          : financialTransactions // ignore: cast_nullable_to_non_nullable
              as List<FinancialTransaction>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RetailSalesDetailModelImpl implements _RetailSalesDetailModel {
  const _$RetailSalesDetailModelImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "company_id") required this.companyId,
      @JsonKey(name: "branch_id") required this.branchId,
      @JsonKey(name: "user_id") required this.userId,
      @JsonKey(name: "user") required this.user,
      @JsonKey(name: "customer_id") required this.customerId,
      @JsonKey(name: "customer") required this.customer,
      @JsonKey(name: "sale_number") required this.saleNumber,
      @JsonKey(name: "sale_date") required this.saleDate,
      @JsonKey(name: "formatted_sale_date") required this.formattedSaleDate,
      @JsonKey(name: "subtotal_amount") required this.subtotalAmount,
      @JsonKey(name: "total_discount_exclusive")
      required this.totalDiscountExclusive,
      @JsonKey(name: "total_discount_inclusive")
      required this.totalDiscountInclusive,
      @JsonKey(name: "tax_amount") required this.taxAmount,
      @JsonKey(name: "total_amount") required this.totalAmount,
      @JsonKey(name: "currency") required this.currency,
      @JsonKey(name: "currency_label") required this.currencyLabel,
      @JsonKey(name: "currency_symbol") required this.currencySymbol,
      @JsonKey(name: "payment_status") required this.paymentStatus,
      @JsonKey(name: "payment_status_label") required this.paymentStatusLabel,
      @JsonKey(name: "status") required this.status,
      @JsonKey(name: "status_label") required this.statusLabel,
      @JsonKey(name: "notes") required this.notes,
      @JsonKey(name: "invoice_id") required this.invoiceId,
      @JsonKey(name: "items") required final List<Item> items,
      @JsonKey(name: "financial_transactions")
      required final List<FinancialTransaction> financialTransactions,
      @JsonKey(name: "created_at") required this.createdAt,
      @JsonKey(name: "updated_at") required this.updatedAt})
      : _items = items,
        _financialTransactions = financialTransactions;

  factory _$RetailSalesDetailModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RetailSalesDetailModelImplFromJson(json);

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
  @JsonKey(name: "user")
  final DataUser user;
  @override
  @JsonKey(name: "customer_id")
  final int customerId;
  @override
  @JsonKey(name: "customer")
  final Customer customer;
  @override
  @JsonKey(name: "sale_number")
  final String saleNumber;
  @override
  @JsonKey(name: "sale_date")
  final DateTime saleDate;
  @override
  @JsonKey(name: "formatted_sale_date")
  final String formattedSaleDate;
  @override
  @JsonKey(name: "subtotal_amount")
  final int subtotalAmount;
  @override
  @JsonKey(name: "total_discount_exclusive")
  final int totalDiscountExclusive;
  @override
  @JsonKey(name: "total_discount_inclusive")
  final int totalDiscountInclusive;
  @override
  @JsonKey(name: "tax_amount")
  final int taxAmount;
  @override
  @JsonKey(name: "total_amount")
  final int totalAmount;
  @override
  @JsonKey(name: "currency")
  final String currency;
  @override
  @JsonKey(name: "currency_label")
  final String currencyLabel;
  @override
  @JsonKey(name: "currency_symbol")
  final String currencySymbol;
  @override
  @JsonKey(name: "payment_status")
  final String paymentStatus;
  @override
  @JsonKey(name: "payment_status_label")
  final String paymentStatusLabel;
  @override
  @JsonKey(name: "status")
  final String status;
  @override
  @JsonKey(name: "status_label")
  final String statusLabel;
  @override
  @JsonKey(name: "notes")
  final dynamic notes;
  @override
  @JsonKey(name: "invoice_id")
  final dynamic invoiceId;
  final List<Item> _items;
  @override
  @JsonKey(name: "items")
  List<Item> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  final List<FinancialTransaction> _financialTransactions;
  @override
  @JsonKey(name: "financial_transactions")
  List<FinancialTransaction> get financialTransactions {
    if (_financialTransactions is EqualUnmodifiableListView)
      return _financialTransactions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_financialTransactions);
  }

  @override
  @JsonKey(name: "created_at")
  final DateTime createdAt;
  @override
  @JsonKey(name: "updated_at")
  final DateTime updatedAt;

  @override
  String toString() {
    return 'RetailSalesDetailModel(id: $id, companyId: $companyId, branchId: $branchId, userId: $userId, user: $user, customerId: $customerId, customer: $customer, saleNumber: $saleNumber, saleDate: $saleDate, formattedSaleDate: $formattedSaleDate, subtotalAmount: $subtotalAmount, totalDiscountExclusive: $totalDiscountExclusive, totalDiscountInclusive: $totalDiscountInclusive, taxAmount: $taxAmount, totalAmount: $totalAmount, currency: $currency, currencyLabel: $currencyLabel, currencySymbol: $currencySymbol, paymentStatus: $paymentStatus, paymentStatusLabel: $paymentStatusLabel, status: $status, statusLabel: $statusLabel, notes: $notes, invoiceId: $invoiceId, items: $items, financialTransactions: $financialTransactions, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RetailSalesDetailModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.companyId, companyId) ||
                other.companyId == companyId) &&
            (identical(other.branchId, branchId) ||
                other.branchId == branchId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.customer, customer) ||
                other.customer == customer) &&
            (identical(other.saleNumber, saleNumber) ||
                other.saleNumber == saleNumber) &&
            (identical(other.saleDate, saleDate) ||
                other.saleDate == saleDate) &&
            (identical(other.formattedSaleDate, formattedSaleDate) ||
                other.formattedSaleDate == formattedSaleDate) &&
            (identical(other.subtotalAmount, subtotalAmount) ||
                other.subtotalAmount == subtotalAmount) &&
            (identical(other.totalDiscountExclusive, totalDiscountExclusive) ||
                other.totalDiscountExclusive == totalDiscountExclusive) &&
            (identical(other.totalDiscountInclusive, totalDiscountInclusive) ||
                other.totalDiscountInclusive == totalDiscountInclusive) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.currencyLabel, currencyLabel) ||
                other.currencyLabel == currencyLabel) &&
            (identical(other.currencySymbol, currencySymbol) ||
                other.currencySymbol == currencySymbol) &&
            (identical(other.paymentStatus, paymentStatus) ||
                other.paymentStatus == paymentStatus) &&
            (identical(other.paymentStatusLabel, paymentStatusLabel) ||
                other.paymentStatusLabel == paymentStatusLabel) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.statusLabel, statusLabel) ||
                other.statusLabel == statusLabel) &&
            const DeepCollectionEquality().equals(other.notes, notes) &&
            const DeepCollectionEquality().equals(other.invoiceId, invoiceId) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            const DeepCollectionEquality()
                .equals(other._financialTransactions, _financialTransactions) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        companyId,
        branchId,
        userId,
        user,
        customerId,
        customer,
        saleNumber,
        saleDate,
        formattedSaleDate,
        subtotalAmount,
        totalDiscountExclusive,
        totalDiscountInclusive,
        taxAmount,
        totalAmount,
        currency,
        currencyLabel,
        currencySymbol,
        paymentStatus,
        paymentStatusLabel,
        status,
        statusLabel,
        const DeepCollectionEquality().hash(notes),
        const DeepCollectionEquality().hash(invoiceId),
        const DeepCollectionEquality().hash(_items),
        const DeepCollectionEquality().hash(_financialTransactions),
        createdAt,
        updatedAt
      ]);

  /// Create a copy of RetailSalesDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RetailSalesDetailModelImplCopyWith<_$RetailSalesDetailModelImpl>
      get copyWith => __$$RetailSalesDetailModelImplCopyWithImpl<
          _$RetailSalesDetailModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RetailSalesDetailModelImplToJson(
      this,
    );
  }
}

abstract class _RetailSalesDetailModel implements RetailSalesDetailModel {
  const factory _RetailSalesDetailModel(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "company_id") required final int companyId,
      @JsonKey(name: "branch_id") required final int branchId,
      @JsonKey(name: "user_id") required final int userId,
      @JsonKey(name: "user") required final DataUser user,
      @JsonKey(name: "customer_id") required final int customerId,
      @JsonKey(name: "customer") required final Customer customer,
      @JsonKey(name: "sale_number") required final String saleNumber,
      @JsonKey(name: "sale_date") required final DateTime saleDate,
      @JsonKey(name: "formatted_sale_date")
      required final String formattedSaleDate,
      @JsonKey(name: "subtotal_amount") required final int subtotalAmount,
      @JsonKey(name: "total_discount_exclusive")
      required final int totalDiscountExclusive,
      @JsonKey(name: "total_discount_inclusive")
      required final int totalDiscountInclusive,
      @JsonKey(name: "tax_amount") required final int taxAmount,
      @JsonKey(name: "total_amount") required final int totalAmount,
      @JsonKey(name: "currency") required final String currency,
      @JsonKey(name: "currency_label") required final String currencyLabel,
      @JsonKey(name: "currency_symbol") required final String currencySymbol,
      @JsonKey(name: "payment_status") required final String paymentStatus,
      @JsonKey(name: "payment_status_label")
      required final String paymentStatusLabel,
      @JsonKey(name: "status") required final String status,
      @JsonKey(name: "status_label") required final String statusLabel,
      @JsonKey(name: "notes") required final dynamic notes,
      @JsonKey(name: "invoice_id") required final dynamic invoiceId,
      @JsonKey(name: "items") required final List<Item> items,
      @JsonKey(name: "financial_transactions")
      required final List<FinancialTransaction> financialTransactions,
      @JsonKey(name: "created_at") required final DateTime createdAt,
      @JsonKey(name: "updated_at")
      required final DateTime updatedAt}) = _$RetailSalesDetailModelImpl;

  factory _RetailSalesDetailModel.fromJson(Map<String, dynamic> json) =
      _$RetailSalesDetailModelImpl.fromJson;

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
  @JsonKey(name: "user")
  DataUser get user;
  @override
  @JsonKey(name: "customer_id")
  int get customerId;
  @override
  @JsonKey(name: "customer")
  Customer get customer;
  @override
  @JsonKey(name: "sale_number")
  String get saleNumber;
  @override
  @JsonKey(name: "sale_date")
  DateTime get saleDate;
  @override
  @JsonKey(name: "formatted_sale_date")
  String get formattedSaleDate;
  @override
  @JsonKey(name: "subtotal_amount")
  int get subtotalAmount;
  @override
  @JsonKey(name: "total_discount_exclusive")
  int get totalDiscountExclusive;
  @override
  @JsonKey(name: "total_discount_inclusive")
  int get totalDiscountInclusive;
  @override
  @JsonKey(name: "tax_amount")
  int get taxAmount;
  @override
  @JsonKey(name: "total_amount")
  int get totalAmount;
  @override
  @JsonKey(name: "currency")
  String get currency;
  @override
  @JsonKey(name: "currency_label")
  String get currencyLabel;
  @override
  @JsonKey(name: "currency_symbol")
  String get currencySymbol;
  @override
  @JsonKey(name: "payment_status")
  String get paymentStatus;
  @override
  @JsonKey(name: "payment_status_label")
  String get paymentStatusLabel;
  @override
  @JsonKey(name: "status")
  String get status;
  @override
  @JsonKey(name: "status_label")
  String get statusLabel;
  @override
  @JsonKey(name: "notes")
  dynamic get notes;
  @override
  @JsonKey(name: "invoice_id")
  dynamic get invoiceId;
  @override
  @JsonKey(name: "items")
  List<Item> get items;
  @override
  @JsonKey(name: "financial_transactions")
  List<FinancialTransaction> get financialTransactions;
  @override
  @JsonKey(name: "created_at")
  DateTime get createdAt;
  @override
  @JsonKey(name: "updated_at")
  DateTime get updatedAt;

  /// Create a copy of RetailSalesDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RetailSalesDetailModelImplCopyWith<_$RetailSalesDetailModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Customer _$CustomerFromJson(Map<String, dynamic> json) {
  return _Customer.fromJson(json);
}

/// @nodoc
mixin _$Customer {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "trade_name")
  dynamic get tradeName => throw _privateConstructorUsedError;
  @JsonKey(name: "first_name")
  String get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: "last_name")
  String get lastName => throw _privateConstructorUsedError;
  @JsonKey(name: "phone")
  dynamic get phone => throw _privateConstructorUsedError;
  @JsonKey(name: "type")
  String get type => throw _privateConstructorUsedError;
  @JsonKey(name: "type_label")
  String get typeLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "is_default_retail_customer")
  bool get isDefaultRetailCustomer => throw _privateConstructorUsedError;
  @JsonKey(name: "full_name")
  String get fullName => throw _privateConstructorUsedError;
  @JsonKey(name: "tax_or_identity_number")
  dynamic get taxOrIdentityNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "email")
  dynamic get email => throw _privateConstructorUsedError;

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
      @JsonKey(name: "name") String name,
      @JsonKey(name: "trade_name") dynamic tradeName,
      @JsonKey(name: "first_name") String firstName,
      @JsonKey(name: "last_name") String lastName,
      @JsonKey(name: "phone") dynamic phone,
      @JsonKey(name: "type") String type,
      @JsonKey(name: "type_label") String typeLabel,
      @JsonKey(name: "is_default_retail_customer") bool isDefaultRetailCustomer,
      @JsonKey(name: "full_name") String fullName,
      @JsonKey(name: "tax_or_identity_number") dynamic taxOrIdentityNumber,
      @JsonKey(name: "email") dynamic email});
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
    Object? name = null,
    Object? tradeName = freezed,
    Object? firstName = null,
    Object? lastName = null,
    Object? phone = freezed,
    Object? type = null,
    Object? typeLabel = null,
    Object? isDefaultRetailCustomer = null,
    Object? fullName = null,
    Object? taxOrIdentityNumber = freezed,
    Object? email = freezed,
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
      tradeName: freezed == tradeName
          ? _value.tradeName
          : tradeName // ignore: cast_nullable_to_non_nullable
              as dynamic,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as dynamic,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      typeLabel: null == typeLabel
          ? _value.typeLabel
          : typeLabel // ignore: cast_nullable_to_non_nullable
              as String,
      isDefaultRetailCustomer: null == isDefaultRetailCustomer
          ? _value.isDefaultRetailCustomer
          : isDefaultRetailCustomer // ignore: cast_nullable_to_non_nullable
              as bool,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      taxOrIdentityNumber: freezed == taxOrIdentityNumber
          ? _value.taxOrIdentityNumber
          : taxOrIdentityNumber // ignore: cast_nullable_to_non_nullable
              as dynamic,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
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
      @JsonKey(name: "name") String name,
      @JsonKey(name: "trade_name") dynamic tradeName,
      @JsonKey(name: "first_name") String firstName,
      @JsonKey(name: "last_name") String lastName,
      @JsonKey(name: "phone") dynamic phone,
      @JsonKey(name: "type") String type,
      @JsonKey(name: "type_label") String typeLabel,
      @JsonKey(name: "is_default_retail_customer") bool isDefaultRetailCustomer,
      @JsonKey(name: "full_name") String fullName,
      @JsonKey(name: "tax_or_identity_number") dynamic taxOrIdentityNumber,
      @JsonKey(name: "email") dynamic email});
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
    Object? name = null,
    Object? tradeName = freezed,
    Object? firstName = null,
    Object? lastName = null,
    Object? phone = freezed,
    Object? type = null,
    Object? typeLabel = null,
    Object? isDefaultRetailCustomer = null,
    Object? fullName = null,
    Object? taxOrIdentityNumber = freezed,
    Object? email = freezed,
  }) {
    return _then(_$CustomerImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      tradeName: freezed == tradeName
          ? _value.tradeName
          : tradeName // ignore: cast_nullable_to_non_nullable
              as dynamic,
      firstName: null == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String,
      lastName: null == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as dynamic,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      typeLabel: null == typeLabel
          ? _value.typeLabel
          : typeLabel // ignore: cast_nullable_to_non_nullable
              as String,
      isDefaultRetailCustomer: null == isDefaultRetailCustomer
          ? _value.isDefaultRetailCustomer
          : isDefaultRetailCustomer // ignore: cast_nullable_to_non_nullable
              as bool,
      fullName: null == fullName
          ? _value.fullName
          : fullName // ignore: cast_nullable_to_non_nullable
              as String,
      taxOrIdentityNumber: freezed == taxOrIdentityNumber
          ? _value.taxOrIdentityNumber
          : taxOrIdentityNumber // ignore: cast_nullable_to_non_nullable
              as dynamic,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CustomerImpl implements _Customer {
  const _$CustomerImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "trade_name") required this.tradeName,
      @JsonKey(name: "first_name") required this.firstName,
      @JsonKey(name: "last_name") required this.lastName,
      @JsonKey(name: "phone") required this.phone,
      @JsonKey(name: "type") required this.type,
      @JsonKey(name: "type_label") required this.typeLabel,
      @JsonKey(name: "is_default_retail_customer")
      required this.isDefaultRetailCustomer,
      @JsonKey(name: "full_name") required this.fullName,
      @JsonKey(name: "tax_or_identity_number")
      required this.taxOrIdentityNumber,
      @JsonKey(name: "email") required this.email});

  factory _$CustomerImpl.fromJson(Map<String, dynamic> json) =>
      _$$CustomerImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "trade_name")
  final dynamic tradeName;
  @override
  @JsonKey(name: "first_name")
  final String firstName;
  @override
  @JsonKey(name: "last_name")
  final String lastName;
  @override
  @JsonKey(name: "phone")
  final dynamic phone;
  @override
  @JsonKey(name: "type")
  final String type;
  @override
  @JsonKey(name: "type_label")
  final String typeLabel;
  @override
  @JsonKey(name: "is_default_retail_customer")
  final bool isDefaultRetailCustomer;
  @override
  @JsonKey(name: "full_name")
  final String fullName;
  @override
  @JsonKey(name: "tax_or_identity_number")
  final dynamic taxOrIdentityNumber;
  @override
  @JsonKey(name: "email")
  final dynamic email;

  @override
  String toString() {
    return 'Customer(id: $id, name: $name, tradeName: $tradeName, firstName: $firstName, lastName: $lastName, phone: $phone, type: $type, typeLabel: $typeLabel, isDefaultRetailCustomer: $isDefaultRetailCustomer, fullName: $fullName, taxOrIdentityNumber: $taxOrIdentityNumber, email: $email)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CustomerImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other.tradeName, tradeName) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            const DeepCollectionEquality().equals(other.phone, phone) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.typeLabel, typeLabel) ||
                other.typeLabel == typeLabel) &&
            (identical(
                    other.isDefaultRetailCustomer, isDefaultRetailCustomer) ||
                other.isDefaultRetailCustomer == isDefaultRetailCustomer) &&
            (identical(other.fullName, fullName) ||
                other.fullName == fullName) &&
            const DeepCollectionEquality()
                .equals(other.taxOrIdentityNumber, taxOrIdentityNumber) &&
            const DeepCollectionEquality().equals(other.email, email));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      const DeepCollectionEquality().hash(tradeName),
      firstName,
      lastName,
      const DeepCollectionEquality().hash(phone),
      type,
      typeLabel,
      isDefaultRetailCustomer,
      fullName,
      const DeepCollectionEquality().hash(taxOrIdentityNumber),
      const DeepCollectionEquality().hash(email));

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
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "trade_name") required final dynamic tradeName,
      @JsonKey(name: "first_name") required final String firstName,
      @JsonKey(name: "last_name") required final String lastName,
      @JsonKey(name: "phone") required final dynamic phone,
      @JsonKey(name: "type") required final String type,
      @JsonKey(name: "type_label") required final String typeLabel,
      @JsonKey(name: "is_default_retail_customer")
      required final bool isDefaultRetailCustomer,
      @JsonKey(name: "full_name") required final String fullName,
      @JsonKey(name: "tax_or_identity_number")
      required final dynamic taxOrIdentityNumber,
      @JsonKey(name: "email") required final dynamic email}) = _$CustomerImpl;

  factory _Customer.fromJson(Map<String, dynamic> json) =
      _$CustomerImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "trade_name")
  dynamic get tradeName;
  @override
  @JsonKey(name: "first_name")
  String get firstName;
  @override
  @JsonKey(name: "last_name")
  String get lastName;
  @override
  @JsonKey(name: "phone")
  dynamic get phone;
  @override
  @JsonKey(name: "type")
  String get type;
  @override
  @JsonKey(name: "type_label")
  String get typeLabel;
  @override
  @JsonKey(name: "is_default_retail_customer")
  bool get isDefaultRetailCustomer;
  @override
  @JsonKey(name: "full_name")
  String get fullName;
  @override
  @JsonKey(name: "tax_or_identity_number")
  dynamic get taxOrIdentityNumber;
  @override
  @JsonKey(name: "email")
  dynamic get email;

  /// Create a copy of Customer
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CustomerImplCopyWith<_$CustomerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

FinancialTransaction _$FinancialTransactionFromJson(Map<String, dynamic> json) {
  return _FinancialTransaction.fromJson(json);
}

/// @nodoc
mixin _$FinancialTransaction {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "company_id")
  int get companyId => throw _privateConstructorUsedError;
  @JsonKey(name: "branch_id")
  int get branchId => throw _privateConstructorUsedError;
  @JsonKey(name: "customer_id")
  int get customerId => throw _privateConstructorUsedError;
  @JsonKey(name: "cash_box_id")
  int get cashBoxId => throw _privateConstructorUsedError;
  @JsonKey(name: "referenceable_id")
  int get referenceableId => throw _privateConstructorUsedError;
  @JsonKey(name: "referenceable_type")
  String get referenceableType => throw _privateConstructorUsedError;
  @JsonKey(name: "referenceable_type_label")
  String get referenceableTypeLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "transaction_type")
  String get transactionType => throw _privateConstructorUsedError;
  @JsonKey(name: "transaction_type_label")
  String get transactionTypeLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "transaction_type_color")
  String get transactionTypeColor => throw _privateConstructorUsedError;
  @JsonKey(name: "payment_method_type")
  String get paymentMethodType => throw _privateConstructorUsedError;
  @JsonKey(name: "payment_method_type_label")
  String get paymentMethodTypeLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "payment_detailable_id")
  dynamic get paymentDetailableId => throw _privateConstructorUsedError;
  @JsonKey(name: "payment_detailable_type")
  dynamic get paymentDetailableType => throw _privateConstructorUsedError;
  @JsonKey(name: "amount")
  int get amount => throw _privateConstructorUsedError;
  @JsonKey(name: "formatted_amount")
  String get formattedAmount => throw _privateConstructorUsedError;
  @JsonKey(name: "currency")
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(name: "currency_label")
  String get currencyLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "currency_symbol")
  String get currencySymbol => throw _privateConstructorUsedError;
  @JsonKey(name: "exchange_rate")
  int get exchangeRate => throw _privateConstructorUsedError;
  @JsonKey(name: "transaction_date")
  DateTime get transactionDate => throw _privateConstructorUsedError;
  @JsonKey(name: "formatted_transaction_date")
  String get formattedTransactionDate => throw _privateConstructorUsedError;
  @JsonKey(name: "due_date")
  dynamic get dueDate => throw _privateConstructorUsedError;
  @JsonKey(name: "formatted_due_date")
  dynamic get formattedDueDate => throw _privateConstructorUsedError;
  @JsonKey(name: "description")
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: "reference_document_no")
  dynamic get referenceDocumentNo => throw _privateConstructorUsedError;
  @JsonKey(name: "status")
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: "status_label")
  String get statusLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "created_by_user_id")
  int get createdByUserId => throw _privateConstructorUsedError;
  @JsonKey(name: "approved_by_user_id")
  dynamic get approvedByUserId => throw _privateConstructorUsedError;
  @JsonKey(name: "approval_date")
  dynamic get approvalDate => throw _privateConstructorUsedError;
  @JsonKey(name: "formatted_approval_date")
  dynamic get formattedApprovalDate => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "formatted_created_at")
  String get formattedCreatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "formatted_updated_at")
  String get formattedUpdatedAt => throw _privateConstructorUsedError;

  /// Serializes this FinancialTransaction to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FinancialTransaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinancialTransactionCopyWith<FinancialTransaction> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinancialTransactionCopyWith<$Res> {
  factory $FinancialTransactionCopyWith(FinancialTransaction value,
          $Res Function(FinancialTransaction) then) =
      _$FinancialTransactionCopyWithImpl<$Res, FinancialTransaction>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "company_id") int companyId,
      @JsonKey(name: "branch_id") int branchId,
      @JsonKey(name: "customer_id") int customerId,
      @JsonKey(name: "cash_box_id") int cashBoxId,
      @JsonKey(name: "referenceable_id") int referenceableId,
      @JsonKey(name: "referenceable_type") String referenceableType,
      @JsonKey(name: "referenceable_type_label") String referenceableTypeLabel,
      @JsonKey(name: "transaction_type") String transactionType,
      @JsonKey(name: "transaction_type_label") String transactionTypeLabel,
      @JsonKey(name: "transaction_type_color") String transactionTypeColor,
      @JsonKey(name: "payment_method_type") String paymentMethodType,
      @JsonKey(name: "payment_method_type_label") String paymentMethodTypeLabel,
      @JsonKey(name: "payment_detailable_id") dynamic paymentDetailableId,
      @JsonKey(name: "payment_detailable_type") dynamic paymentDetailableType,
      @JsonKey(name: "amount") int amount,
      @JsonKey(name: "formatted_amount") String formattedAmount,
      @JsonKey(name: "currency") String currency,
      @JsonKey(name: "currency_label") String currencyLabel,
      @JsonKey(name: "currency_symbol") String currencySymbol,
      @JsonKey(name: "exchange_rate") int exchangeRate,
      @JsonKey(name: "transaction_date") DateTime transactionDate,
      @JsonKey(name: "formatted_transaction_date")
      String formattedTransactionDate,
      @JsonKey(name: "due_date") dynamic dueDate,
      @JsonKey(name: "formatted_due_date") dynamic formattedDueDate,
      @JsonKey(name: "description") String description,
      @JsonKey(name: "reference_document_no") dynamic referenceDocumentNo,
      @JsonKey(name: "status") String status,
      @JsonKey(name: "status_label") String statusLabel,
      @JsonKey(name: "created_by_user_id") int createdByUserId,
      @JsonKey(name: "approved_by_user_id") dynamic approvedByUserId,
      @JsonKey(name: "approval_date") dynamic approvalDate,
      @JsonKey(name: "formatted_approval_date") dynamic formattedApprovalDate,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "formatted_created_at") String formattedCreatedAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "formatted_updated_at") String formattedUpdatedAt});
}

/// @nodoc
class _$FinancialTransactionCopyWithImpl<$Res,
        $Val extends FinancialTransaction>
    implements $FinancialTransactionCopyWith<$Res> {
  _$FinancialTransactionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinancialTransaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? companyId = null,
    Object? branchId = null,
    Object? customerId = null,
    Object? cashBoxId = null,
    Object? referenceableId = null,
    Object? referenceableType = null,
    Object? referenceableTypeLabel = null,
    Object? transactionType = null,
    Object? transactionTypeLabel = null,
    Object? transactionTypeColor = null,
    Object? paymentMethodType = null,
    Object? paymentMethodTypeLabel = null,
    Object? paymentDetailableId = freezed,
    Object? paymentDetailableType = freezed,
    Object? amount = null,
    Object? formattedAmount = null,
    Object? currency = null,
    Object? currencyLabel = null,
    Object? currencySymbol = null,
    Object? exchangeRate = null,
    Object? transactionDate = null,
    Object? formattedTransactionDate = null,
    Object? dueDate = freezed,
    Object? formattedDueDate = freezed,
    Object? description = null,
    Object? referenceDocumentNo = freezed,
    Object? status = null,
    Object? statusLabel = null,
    Object? createdByUserId = null,
    Object? approvedByUserId = freezed,
    Object? approvalDate = freezed,
    Object? formattedApprovalDate = freezed,
    Object? createdAt = null,
    Object? formattedCreatedAt = null,
    Object? updatedAt = null,
    Object? formattedUpdatedAt = null,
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
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
      cashBoxId: null == cashBoxId
          ? _value.cashBoxId
          : cashBoxId // ignore: cast_nullable_to_non_nullable
              as int,
      referenceableId: null == referenceableId
          ? _value.referenceableId
          : referenceableId // ignore: cast_nullable_to_non_nullable
              as int,
      referenceableType: null == referenceableType
          ? _value.referenceableType
          : referenceableType // ignore: cast_nullable_to_non_nullable
              as String,
      referenceableTypeLabel: null == referenceableTypeLabel
          ? _value.referenceableTypeLabel
          : referenceableTypeLabel // ignore: cast_nullable_to_non_nullable
              as String,
      transactionType: null == transactionType
          ? _value.transactionType
          : transactionType // ignore: cast_nullable_to_non_nullable
              as String,
      transactionTypeLabel: null == transactionTypeLabel
          ? _value.transactionTypeLabel
          : transactionTypeLabel // ignore: cast_nullable_to_non_nullable
              as String,
      transactionTypeColor: null == transactionTypeColor
          ? _value.transactionTypeColor
          : transactionTypeColor // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethodType: null == paymentMethodType
          ? _value.paymentMethodType
          : paymentMethodType // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethodTypeLabel: null == paymentMethodTypeLabel
          ? _value.paymentMethodTypeLabel
          : paymentMethodTypeLabel // ignore: cast_nullable_to_non_nullable
              as String,
      paymentDetailableId: freezed == paymentDetailableId
          ? _value.paymentDetailableId
          : paymentDetailableId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      paymentDetailableType: freezed == paymentDetailableType
          ? _value.paymentDetailableType
          : paymentDetailableType // ignore: cast_nullable_to_non_nullable
              as dynamic,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int,
      formattedAmount: null == formattedAmount
          ? _value.formattedAmount
          : formattedAmount // ignore: cast_nullable_to_non_nullable
              as String,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      currencyLabel: null == currencyLabel
          ? _value.currencyLabel
          : currencyLabel // ignore: cast_nullable_to_non_nullable
              as String,
      currencySymbol: null == currencySymbol
          ? _value.currencySymbol
          : currencySymbol // ignore: cast_nullable_to_non_nullable
              as String,
      exchangeRate: null == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as int,
      transactionDate: null == transactionDate
          ? _value.transactionDate
          : transactionDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      formattedTransactionDate: null == formattedTransactionDate
          ? _value.formattedTransactionDate
          : formattedTransactionDate // ignore: cast_nullable_to_non_nullable
              as String,
      dueDate: freezed == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as dynamic,
      formattedDueDate: freezed == formattedDueDate
          ? _value.formattedDueDate
          : formattedDueDate // ignore: cast_nullable_to_non_nullable
              as dynamic,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      referenceDocumentNo: freezed == referenceDocumentNo
          ? _value.referenceDocumentNo
          : referenceDocumentNo // ignore: cast_nullable_to_non_nullable
              as dynamic,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      statusLabel: null == statusLabel
          ? _value.statusLabel
          : statusLabel // ignore: cast_nullable_to_non_nullable
              as String,
      createdByUserId: null == createdByUserId
          ? _value.createdByUserId
          : createdByUserId // ignore: cast_nullable_to_non_nullable
              as int,
      approvedByUserId: freezed == approvedByUserId
          ? _value.approvedByUserId
          : approvedByUserId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      approvalDate: freezed == approvalDate
          ? _value.approvalDate
          : approvalDate // ignore: cast_nullable_to_non_nullable
              as dynamic,
      formattedApprovalDate: freezed == formattedApprovalDate
          ? _value.formattedApprovalDate
          : formattedApprovalDate // ignore: cast_nullable_to_non_nullable
              as dynamic,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      formattedCreatedAt: null == formattedCreatedAt
          ? _value.formattedCreatedAt
          : formattedCreatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      formattedUpdatedAt: null == formattedUpdatedAt
          ? _value.formattedUpdatedAt
          : formattedUpdatedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FinancialTransactionImplCopyWith<$Res>
    implements $FinancialTransactionCopyWith<$Res> {
  factory _$$FinancialTransactionImplCopyWith(_$FinancialTransactionImpl value,
          $Res Function(_$FinancialTransactionImpl) then) =
      __$$FinancialTransactionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "company_id") int companyId,
      @JsonKey(name: "branch_id") int branchId,
      @JsonKey(name: "customer_id") int customerId,
      @JsonKey(name: "cash_box_id") int cashBoxId,
      @JsonKey(name: "referenceable_id") int referenceableId,
      @JsonKey(name: "referenceable_type") String referenceableType,
      @JsonKey(name: "referenceable_type_label") String referenceableTypeLabel,
      @JsonKey(name: "transaction_type") String transactionType,
      @JsonKey(name: "transaction_type_label") String transactionTypeLabel,
      @JsonKey(name: "transaction_type_color") String transactionTypeColor,
      @JsonKey(name: "payment_method_type") String paymentMethodType,
      @JsonKey(name: "payment_method_type_label") String paymentMethodTypeLabel,
      @JsonKey(name: "payment_detailable_id") dynamic paymentDetailableId,
      @JsonKey(name: "payment_detailable_type") dynamic paymentDetailableType,
      @JsonKey(name: "amount") int amount,
      @JsonKey(name: "formatted_amount") String formattedAmount,
      @JsonKey(name: "currency") String currency,
      @JsonKey(name: "currency_label") String currencyLabel,
      @JsonKey(name: "currency_symbol") String currencySymbol,
      @JsonKey(name: "exchange_rate") int exchangeRate,
      @JsonKey(name: "transaction_date") DateTime transactionDate,
      @JsonKey(name: "formatted_transaction_date")
      String formattedTransactionDate,
      @JsonKey(name: "due_date") dynamic dueDate,
      @JsonKey(name: "formatted_due_date") dynamic formattedDueDate,
      @JsonKey(name: "description") String description,
      @JsonKey(name: "reference_document_no") dynamic referenceDocumentNo,
      @JsonKey(name: "status") String status,
      @JsonKey(name: "status_label") String statusLabel,
      @JsonKey(name: "created_by_user_id") int createdByUserId,
      @JsonKey(name: "approved_by_user_id") dynamic approvedByUserId,
      @JsonKey(name: "approval_date") dynamic approvalDate,
      @JsonKey(name: "formatted_approval_date") dynamic formattedApprovalDate,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "formatted_created_at") String formattedCreatedAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "formatted_updated_at") String formattedUpdatedAt});
}

/// @nodoc
class __$$FinancialTransactionImplCopyWithImpl<$Res>
    extends _$FinancialTransactionCopyWithImpl<$Res, _$FinancialTransactionImpl>
    implements _$$FinancialTransactionImplCopyWith<$Res> {
  __$$FinancialTransactionImplCopyWithImpl(_$FinancialTransactionImpl _value,
      $Res Function(_$FinancialTransactionImpl) _then)
      : super(_value, _then);

  /// Create a copy of FinancialTransaction
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? companyId = null,
    Object? branchId = null,
    Object? customerId = null,
    Object? cashBoxId = null,
    Object? referenceableId = null,
    Object? referenceableType = null,
    Object? referenceableTypeLabel = null,
    Object? transactionType = null,
    Object? transactionTypeLabel = null,
    Object? transactionTypeColor = null,
    Object? paymentMethodType = null,
    Object? paymentMethodTypeLabel = null,
    Object? paymentDetailableId = freezed,
    Object? paymentDetailableType = freezed,
    Object? amount = null,
    Object? formattedAmount = null,
    Object? currency = null,
    Object? currencyLabel = null,
    Object? currencySymbol = null,
    Object? exchangeRate = null,
    Object? transactionDate = null,
    Object? formattedTransactionDate = null,
    Object? dueDate = freezed,
    Object? formattedDueDate = freezed,
    Object? description = null,
    Object? referenceDocumentNo = freezed,
    Object? status = null,
    Object? statusLabel = null,
    Object? createdByUserId = null,
    Object? approvedByUserId = freezed,
    Object? approvalDate = freezed,
    Object? formattedApprovalDate = freezed,
    Object? createdAt = null,
    Object? formattedCreatedAt = null,
    Object? updatedAt = null,
    Object? formattedUpdatedAt = null,
  }) {
    return _then(_$FinancialTransactionImpl(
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
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
      cashBoxId: null == cashBoxId
          ? _value.cashBoxId
          : cashBoxId // ignore: cast_nullable_to_non_nullable
              as int,
      referenceableId: null == referenceableId
          ? _value.referenceableId
          : referenceableId // ignore: cast_nullable_to_non_nullable
              as int,
      referenceableType: null == referenceableType
          ? _value.referenceableType
          : referenceableType // ignore: cast_nullable_to_non_nullable
              as String,
      referenceableTypeLabel: null == referenceableTypeLabel
          ? _value.referenceableTypeLabel
          : referenceableTypeLabel // ignore: cast_nullable_to_non_nullable
              as String,
      transactionType: null == transactionType
          ? _value.transactionType
          : transactionType // ignore: cast_nullable_to_non_nullable
              as String,
      transactionTypeLabel: null == transactionTypeLabel
          ? _value.transactionTypeLabel
          : transactionTypeLabel // ignore: cast_nullable_to_non_nullable
              as String,
      transactionTypeColor: null == transactionTypeColor
          ? _value.transactionTypeColor
          : transactionTypeColor // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethodType: null == paymentMethodType
          ? _value.paymentMethodType
          : paymentMethodType // ignore: cast_nullable_to_non_nullable
              as String,
      paymentMethodTypeLabel: null == paymentMethodTypeLabel
          ? _value.paymentMethodTypeLabel
          : paymentMethodTypeLabel // ignore: cast_nullable_to_non_nullable
              as String,
      paymentDetailableId: freezed == paymentDetailableId
          ? _value.paymentDetailableId
          : paymentDetailableId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      paymentDetailableType: freezed == paymentDetailableType
          ? _value.paymentDetailableType
          : paymentDetailableType // ignore: cast_nullable_to_non_nullable
              as dynamic,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int,
      formattedAmount: null == formattedAmount
          ? _value.formattedAmount
          : formattedAmount // ignore: cast_nullable_to_non_nullable
              as String,
      currency: null == currency
          ? _value.currency
          : currency // ignore: cast_nullable_to_non_nullable
              as String,
      currencyLabel: null == currencyLabel
          ? _value.currencyLabel
          : currencyLabel // ignore: cast_nullable_to_non_nullable
              as String,
      currencySymbol: null == currencySymbol
          ? _value.currencySymbol
          : currencySymbol // ignore: cast_nullable_to_non_nullable
              as String,
      exchangeRate: null == exchangeRate
          ? _value.exchangeRate
          : exchangeRate // ignore: cast_nullable_to_non_nullable
              as int,
      transactionDate: null == transactionDate
          ? _value.transactionDate
          : transactionDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      formattedTransactionDate: null == formattedTransactionDate
          ? _value.formattedTransactionDate
          : formattedTransactionDate // ignore: cast_nullable_to_non_nullable
              as String,
      dueDate: freezed == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as dynamic,
      formattedDueDate: freezed == formattedDueDate
          ? _value.formattedDueDate
          : formattedDueDate // ignore: cast_nullable_to_non_nullable
              as dynamic,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      referenceDocumentNo: freezed == referenceDocumentNo
          ? _value.referenceDocumentNo
          : referenceDocumentNo // ignore: cast_nullable_to_non_nullable
              as dynamic,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      statusLabel: null == statusLabel
          ? _value.statusLabel
          : statusLabel // ignore: cast_nullable_to_non_nullable
              as String,
      createdByUserId: null == createdByUserId
          ? _value.createdByUserId
          : createdByUserId // ignore: cast_nullable_to_non_nullable
              as int,
      approvedByUserId: freezed == approvedByUserId
          ? _value.approvedByUserId
          : approvedByUserId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      approvalDate: freezed == approvalDate
          ? _value.approvalDate
          : approvalDate // ignore: cast_nullable_to_non_nullable
              as dynamic,
      formattedApprovalDate: freezed == formattedApprovalDate
          ? _value.formattedApprovalDate
          : formattedApprovalDate // ignore: cast_nullable_to_non_nullable
              as dynamic,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      formattedCreatedAt: null == formattedCreatedAt
          ? _value.formattedCreatedAt
          : formattedCreatedAt // ignore: cast_nullable_to_non_nullable
              as String,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      formattedUpdatedAt: null == formattedUpdatedAt
          ? _value.formattedUpdatedAt
          : formattedUpdatedAt // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FinancialTransactionImpl implements _FinancialTransaction {
  const _$FinancialTransactionImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "company_id") required this.companyId,
      @JsonKey(name: "branch_id") required this.branchId,
      @JsonKey(name: "customer_id") required this.customerId,
      @JsonKey(name: "cash_box_id") required this.cashBoxId,
      @JsonKey(name: "referenceable_id") required this.referenceableId,
      @JsonKey(name: "referenceable_type") required this.referenceableType,
      @JsonKey(name: "referenceable_type_label")
      required this.referenceableTypeLabel,
      @JsonKey(name: "transaction_type") required this.transactionType,
      @JsonKey(name: "transaction_type_label")
      required this.transactionTypeLabel,
      @JsonKey(name: "transaction_type_color")
      required this.transactionTypeColor,
      @JsonKey(name: "payment_method_type") required this.paymentMethodType,
      @JsonKey(name: "payment_method_type_label")
      required this.paymentMethodTypeLabel,
      @JsonKey(name: "payment_detailable_id") required this.paymentDetailableId,
      @JsonKey(name: "payment_detailable_type")
      required this.paymentDetailableType,
      @JsonKey(name: "amount") required this.amount,
      @JsonKey(name: "formatted_amount") required this.formattedAmount,
      @JsonKey(name: "currency") required this.currency,
      @JsonKey(name: "currency_label") required this.currencyLabel,
      @JsonKey(name: "currency_symbol") required this.currencySymbol,
      @JsonKey(name: "exchange_rate") required this.exchangeRate,
      @JsonKey(name: "transaction_date") required this.transactionDate,
      @JsonKey(name: "formatted_transaction_date")
      required this.formattedTransactionDate,
      @JsonKey(name: "due_date") required this.dueDate,
      @JsonKey(name: "formatted_due_date") required this.formattedDueDate,
      @JsonKey(name: "description") required this.description,
      @JsonKey(name: "reference_document_no") required this.referenceDocumentNo,
      @JsonKey(name: "status") required this.status,
      @JsonKey(name: "status_label") required this.statusLabel,
      @JsonKey(name: "created_by_user_id") required this.createdByUserId,
      @JsonKey(name: "approved_by_user_id") required this.approvedByUserId,
      @JsonKey(name: "approval_date") required this.approvalDate,
      @JsonKey(name: "formatted_approval_date")
      required this.formattedApprovalDate,
      @JsonKey(name: "created_at") required this.createdAt,
      @JsonKey(name: "formatted_created_at") required this.formattedCreatedAt,
      @JsonKey(name: "updated_at") required this.updatedAt,
      @JsonKey(name: "formatted_updated_at") required this.formattedUpdatedAt});

  factory _$FinancialTransactionImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinancialTransactionImplFromJson(json);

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
  @JsonKey(name: "customer_id")
  final int customerId;
  @override
  @JsonKey(name: "cash_box_id")
  final int cashBoxId;
  @override
  @JsonKey(name: "referenceable_id")
  final int referenceableId;
  @override
  @JsonKey(name: "referenceable_type")
  final String referenceableType;
  @override
  @JsonKey(name: "referenceable_type_label")
  final String referenceableTypeLabel;
  @override
  @JsonKey(name: "transaction_type")
  final String transactionType;
  @override
  @JsonKey(name: "transaction_type_label")
  final String transactionTypeLabel;
  @override
  @JsonKey(name: "transaction_type_color")
  final String transactionTypeColor;
  @override
  @JsonKey(name: "payment_method_type")
  final String paymentMethodType;
  @override
  @JsonKey(name: "payment_method_type_label")
  final String paymentMethodTypeLabel;
  @override
  @JsonKey(name: "payment_detailable_id")
  final dynamic paymentDetailableId;
  @override
  @JsonKey(name: "payment_detailable_type")
  final dynamic paymentDetailableType;
  @override
  @JsonKey(name: "amount")
  final int amount;
  @override
  @JsonKey(name: "formatted_amount")
  final String formattedAmount;
  @override
  @JsonKey(name: "currency")
  final String currency;
  @override
  @JsonKey(name: "currency_label")
  final String currencyLabel;
  @override
  @JsonKey(name: "currency_symbol")
  final String currencySymbol;
  @override
  @JsonKey(name: "exchange_rate")
  final int exchangeRate;
  @override
  @JsonKey(name: "transaction_date")
  final DateTime transactionDate;
  @override
  @JsonKey(name: "formatted_transaction_date")
  final String formattedTransactionDate;
  @override
  @JsonKey(name: "due_date")
  final dynamic dueDate;
  @override
  @JsonKey(name: "formatted_due_date")
  final dynamic formattedDueDate;
  @override
  @JsonKey(name: "description")
  final String description;
  @override
  @JsonKey(name: "reference_document_no")
  final dynamic referenceDocumentNo;
  @override
  @JsonKey(name: "status")
  final String status;
  @override
  @JsonKey(name: "status_label")
  final String statusLabel;
  @override
  @JsonKey(name: "created_by_user_id")
  final int createdByUserId;
  @override
  @JsonKey(name: "approved_by_user_id")
  final dynamic approvedByUserId;
  @override
  @JsonKey(name: "approval_date")
  final dynamic approvalDate;
  @override
  @JsonKey(name: "formatted_approval_date")
  final dynamic formattedApprovalDate;
  @override
  @JsonKey(name: "created_at")
  final DateTime createdAt;
  @override
  @JsonKey(name: "formatted_created_at")
  final String formattedCreatedAt;
  @override
  @JsonKey(name: "updated_at")
  final DateTime updatedAt;
  @override
  @JsonKey(name: "formatted_updated_at")
  final String formattedUpdatedAt;

  @override
  String toString() {
    return 'FinancialTransaction(id: $id, companyId: $companyId, branchId: $branchId, customerId: $customerId, cashBoxId: $cashBoxId, referenceableId: $referenceableId, referenceableType: $referenceableType, referenceableTypeLabel: $referenceableTypeLabel, transactionType: $transactionType, transactionTypeLabel: $transactionTypeLabel, transactionTypeColor: $transactionTypeColor, paymentMethodType: $paymentMethodType, paymentMethodTypeLabel: $paymentMethodTypeLabel, paymentDetailableId: $paymentDetailableId, paymentDetailableType: $paymentDetailableType, amount: $amount, formattedAmount: $formattedAmount, currency: $currency, currencyLabel: $currencyLabel, currencySymbol: $currencySymbol, exchangeRate: $exchangeRate, transactionDate: $transactionDate, formattedTransactionDate: $formattedTransactionDate, dueDate: $dueDate, formattedDueDate: $formattedDueDate, description: $description, referenceDocumentNo: $referenceDocumentNo, status: $status, statusLabel: $statusLabel, createdByUserId: $createdByUserId, approvedByUserId: $approvedByUserId, approvalDate: $approvalDate, formattedApprovalDate: $formattedApprovalDate, createdAt: $createdAt, formattedCreatedAt: $formattedCreatedAt, updatedAt: $updatedAt, formattedUpdatedAt: $formattedUpdatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinancialTransactionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.companyId, companyId) ||
                other.companyId == companyId) &&
            (identical(other.branchId, branchId) ||
                other.branchId == branchId) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.cashBoxId, cashBoxId) ||
                other.cashBoxId == cashBoxId) &&
            (identical(other.referenceableId, referenceableId) ||
                other.referenceableId == referenceableId) &&
            (identical(other.referenceableType, referenceableType) ||
                other.referenceableType == referenceableType) &&
            (identical(other.referenceableTypeLabel, referenceableTypeLabel) ||
                other.referenceableTypeLabel == referenceableTypeLabel) &&
            (identical(other.transactionType, transactionType) ||
                other.transactionType == transactionType) &&
            (identical(other.transactionTypeLabel, transactionTypeLabel) ||
                other.transactionTypeLabel == transactionTypeLabel) &&
            (identical(other.transactionTypeColor, transactionTypeColor) ||
                other.transactionTypeColor == transactionTypeColor) &&
            (identical(other.paymentMethodType, paymentMethodType) ||
                other.paymentMethodType == paymentMethodType) &&
            (identical(other.paymentMethodTypeLabel, paymentMethodTypeLabel) ||
                other.paymentMethodTypeLabel == paymentMethodTypeLabel) &&
            const DeepCollectionEquality()
                .equals(other.paymentDetailableId, paymentDetailableId) &&
            const DeepCollectionEquality()
                .equals(other.paymentDetailableType, paymentDetailableType) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.formattedAmount, formattedAmount) ||
                other.formattedAmount == formattedAmount) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.currencyLabel, currencyLabel) ||
                other.currencyLabel == currencyLabel) &&
            (identical(other.currencySymbol, currencySymbol) ||
                other.currencySymbol == currencySymbol) &&
            (identical(other.exchangeRate, exchangeRate) ||
                other.exchangeRate == exchangeRate) &&
            (identical(other.transactionDate, transactionDate) ||
                other.transactionDate == transactionDate) &&
            (identical(
                    other.formattedTransactionDate, formattedTransactionDate) ||
                other.formattedTransactionDate == formattedTransactionDate) &&
            const DeepCollectionEquality().equals(other.dueDate, dueDate) &&
            const DeepCollectionEquality()
                .equals(other.formattedDueDate, formattedDueDate) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality()
                .equals(other.referenceDocumentNo, referenceDocumentNo) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.statusLabel, statusLabel) ||
                other.statusLabel == statusLabel) &&
            (identical(other.createdByUserId, createdByUserId) ||
                other.createdByUserId == createdByUserId) &&
            const DeepCollectionEquality()
                .equals(other.approvedByUserId, approvedByUserId) &&
            const DeepCollectionEquality()
                .equals(other.approvalDate, approvalDate) &&
            const DeepCollectionEquality()
                .equals(other.formattedApprovalDate, formattedApprovalDate) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.formattedCreatedAt, formattedCreatedAt) ||
                other.formattedCreatedAt == formattedCreatedAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.formattedUpdatedAt, formattedUpdatedAt) ||
                other.formattedUpdatedAt == formattedUpdatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        companyId,
        branchId,
        customerId,
        cashBoxId,
        referenceableId,
        referenceableType,
        referenceableTypeLabel,
        transactionType,
        transactionTypeLabel,
        transactionTypeColor,
        paymentMethodType,
        paymentMethodTypeLabel,
        const DeepCollectionEquality().hash(paymentDetailableId),
        const DeepCollectionEquality().hash(paymentDetailableType),
        amount,
        formattedAmount,
        currency,
        currencyLabel,
        currencySymbol,
        exchangeRate,
        transactionDate,
        formattedTransactionDate,
        const DeepCollectionEquality().hash(dueDate),
        const DeepCollectionEquality().hash(formattedDueDate),
        description,
        const DeepCollectionEquality().hash(referenceDocumentNo),
        status,
        statusLabel,
        createdByUserId,
        const DeepCollectionEquality().hash(approvedByUserId),
        const DeepCollectionEquality().hash(approvalDate),
        const DeepCollectionEquality().hash(formattedApprovalDate),
        createdAt,
        formattedCreatedAt,
        updatedAt,
        formattedUpdatedAt
      ]);

  /// Create a copy of FinancialTransaction
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinancialTransactionImplCopyWith<_$FinancialTransactionImpl>
      get copyWith =>
          __$$FinancialTransactionImplCopyWithImpl<_$FinancialTransactionImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FinancialTransactionImplToJson(
      this,
    );
  }
}

abstract class _FinancialTransaction implements FinancialTransaction {
  const factory _FinancialTransaction(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "company_id") required final int companyId,
      @JsonKey(name: "branch_id") required final int branchId,
      @JsonKey(name: "customer_id") required final int customerId,
      @JsonKey(name: "cash_box_id") required final int cashBoxId,
      @JsonKey(name: "referenceable_id") required final int referenceableId,
      @JsonKey(name: "referenceable_type")
      required final String referenceableType,
      @JsonKey(name: "referenceable_type_label")
      required final String referenceableTypeLabel,
      @JsonKey(name: "transaction_type") required final String transactionType,
      @JsonKey(name: "transaction_type_label")
      required final String transactionTypeLabel,
      @JsonKey(name: "transaction_type_color")
      required final String transactionTypeColor,
      @JsonKey(name: "payment_method_type")
      required final String paymentMethodType,
      @JsonKey(name: "payment_method_type_label")
      required final String paymentMethodTypeLabel,
      @JsonKey(name: "payment_detailable_id")
      required final dynamic paymentDetailableId,
      @JsonKey(name: "payment_detailable_type")
      required final dynamic paymentDetailableType,
      @JsonKey(name: "amount") required final int amount,
      @JsonKey(name: "formatted_amount") required final String formattedAmount,
      @JsonKey(name: "currency") required final String currency,
      @JsonKey(name: "currency_label") required final String currencyLabel,
      @JsonKey(name: "currency_symbol") required final String currencySymbol,
      @JsonKey(name: "exchange_rate") required final int exchangeRate,
      @JsonKey(name: "transaction_date")
      required final DateTime transactionDate,
      @JsonKey(name: "formatted_transaction_date")
      required final String formattedTransactionDate,
      @JsonKey(name: "due_date") required final dynamic dueDate,
      @JsonKey(name: "formatted_due_date")
      required final dynamic formattedDueDate,
      @JsonKey(name: "description") required final String description,
      @JsonKey(name: "reference_document_no")
      required final dynamic referenceDocumentNo,
      @JsonKey(name: "status") required final String status,
      @JsonKey(name: "status_label") required final String statusLabel,
      @JsonKey(name: "created_by_user_id") required final int createdByUserId,
      @JsonKey(name: "approved_by_user_id")
      required final dynamic approvedByUserId,
      @JsonKey(name: "approval_date") required final dynamic approvalDate,
      @JsonKey(name: "formatted_approval_date")
      required final dynamic formattedApprovalDate,
      @JsonKey(name: "created_at") required final DateTime createdAt,
      @JsonKey(name: "formatted_created_at")
      required final String formattedCreatedAt,
      @JsonKey(name: "updated_at") required final DateTime updatedAt,
      @JsonKey(name: "formatted_updated_at")
      required final String formattedUpdatedAt}) = _$FinancialTransactionImpl;

  factory _FinancialTransaction.fromJson(Map<String, dynamic> json) =
      _$FinancialTransactionImpl.fromJson;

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
  @JsonKey(name: "customer_id")
  int get customerId;
  @override
  @JsonKey(name: "cash_box_id")
  int get cashBoxId;
  @override
  @JsonKey(name: "referenceable_id")
  int get referenceableId;
  @override
  @JsonKey(name: "referenceable_type")
  String get referenceableType;
  @override
  @JsonKey(name: "referenceable_type_label")
  String get referenceableTypeLabel;
  @override
  @JsonKey(name: "transaction_type")
  String get transactionType;
  @override
  @JsonKey(name: "transaction_type_label")
  String get transactionTypeLabel;
  @override
  @JsonKey(name: "transaction_type_color")
  String get transactionTypeColor;
  @override
  @JsonKey(name: "payment_method_type")
  String get paymentMethodType;
  @override
  @JsonKey(name: "payment_method_type_label")
  String get paymentMethodTypeLabel;
  @override
  @JsonKey(name: "payment_detailable_id")
  dynamic get paymentDetailableId;
  @override
  @JsonKey(name: "payment_detailable_type")
  dynamic get paymentDetailableType;
  @override
  @JsonKey(name: "amount")
  int get amount;
  @override
  @JsonKey(name: "formatted_amount")
  String get formattedAmount;
  @override
  @JsonKey(name: "currency")
  String get currency;
  @override
  @JsonKey(name: "currency_label")
  String get currencyLabel;
  @override
  @JsonKey(name: "currency_symbol")
  String get currencySymbol;
  @override
  @JsonKey(name: "exchange_rate")
  int get exchangeRate;
  @override
  @JsonKey(name: "transaction_date")
  DateTime get transactionDate;
  @override
  @JsonKey(name: "formatted_transaction_date")
  String get formattedTransactionDate;
  @override
  @JsonKey(name: "due_date")
  dynamic get dueDate;
  @override
  @JsonKey(name: "formatted_due_date")
  dynamic get formattedDueDate;
  @override
  @JsonKey(name: "description")
  String get description;
  @override
  @JsonKey(name: "reference_document_no")
  dynamic get referenceDocumentNo;
  @override
  @JsonKey(name: "status")
  String get status;
  @override
  @JsonKey(name: "status_label")
  String get statusLabel;
  @override
  @JsonKey(name: "created_by_user_id")
  int get createdByUserId;
  @override
  @JsonKey(name: "approved_by_user_id")
  dynamic get approvedByUserId;
  @override
  @JsonKey(name: "approval_date")
  dynamic get approvalDate;
  @override
  @JsonKey(name: "formatted_approval_date")
  dynamic get formattedApprovalDate;
  @override
  @JsonKey(name: "created_at")
  DateTime get createdAt;
  @override
  @JsonKey(name: "formatted_created_at")
  String get formattedCreatedAt;
  @override
  @JsonKey(name: "updated_at")
  DateTime get updatedAt;
  @override
  @JsonKey(name: "formatted_updated_at")
  String get formattedUpdatedAt;

  /// Create a copy of FinancialTransaction
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinancialTransactionImplCopyWith<_$FinancialTransactionImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Item _$ItemFromJson(Map<String, dynamic> json) {
  return _Item.fromJson(json);
}

/// @nodoc
mixin _$Item {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "sale_id")
  int get saleId => throw _privateConstructorUsedError;
  @JsonKey(name: "product_id")
  int get productId => throw _privateConstructorUsedError;
  @JsonKey(name: "product")
  Product get product => throw _privateConstructorUsedError;
  @JsonKey(name: "product_variation_id")
  dynamic get productVariationId => throw _privateConstructorUsedError;
  @JsonKey(name: "product_variation")
  dynamic get productVariation => throw _privateConstructorUsedError;
  @JsonKey(name: "product_name")
  String get productName => throw _privateConstructorUsedError;
  @JsonKey(name: "variation_name")
  dynamic get variationName => throw _privateConstructorUsedError;
  @JsonKey(name: "quantity")
  int get quantity => throw _privateConstructorUsedError;
  @JsonKey(name: "unit_price")
  int get unitPrice => throw _privateConstructorUsedError;
  @JsonKey(name: "subtotal")
  int get subtotal => throw _privateConstructorUsedError;
  @JsonKey(name: "discount_per_unit")
  int get discountPerUnit => throw _privateConstructorUsedError;
  @JsonKey(name: "discount_type")
  String get discountType => throw _privateConstructorUsedError;
  @JsonKey(name: "total_discount")
  int get totalDiscount => throw _privateConstructorUsedError;
  @JsonKey(name: "discount_amount_exclusive")
  int get discountAmountExclusive => throw _privateConstructorUsedError;
  @JsonKey(name: "taxable_amount")
  int get taxableAmount => throw _privateConstructorUsedError;
  @JsonKey(name: "tax_rate")
  int get taxRate => throw _privateConstructorUsedError;
  @JsonKey(name: "tax_amount")
  int get taxAmount => throw _privateConstructorUsedError;
  @JsonKey(name: "total_item_price")
  int get totalItemPrice => throw _privateConstructorUsedError;

  /// Serializes this Item to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ItemCopyWith<Item> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ItemCopyWith<$Res> {
  factory $ItemCopyWith(Item value, $Res Function(Item) then) =
      _$ItemCopyWithImpl<$Res, Item>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "sale_id") int saleId,
      @JsonKey(name: "product_id") int productId,
      @JsonKey(name: "product") Product product,
      @JsonKey(name: "product_variation_id") dynamic productVariationId,
      @JsonKey(name: "product_variation") dynamic productVariation,
      @JsonKey(name: "product_name") String productName,
      @JsonKey(name: "variation_name") dynamic variationName,
      @JsonKey(name: "quantity") int quantity,
      @JsonKey(name: "unit_price") int unitPrice,
      @JsonKey(name: "subtotal") int subtotal,
      @JsonKey(name: "discount_per_unit") int discountPerUnit,
      @JsonKey(name: "discount_type") String discountType,
      @JsonKey(name: "total_discount") int totalDiscount,
      @JsonKey(name: "discount_amount_exclusive") int discountAmountExclusive,
      @JsonKey(name: "taxable_amount") int taxableAmount,
      @JsonKey(name: "tax_rate") int taxRate,
      @JsonKey(name: "tax_amount") int taxAmount,
      @JsonKey(name: "total_item_price") int totalItemPrice});

  $ProductCopyWith<$Res> get product;
}

/// @nodoc
class _$ItemCopyWithImpl<$Res, $Val extends Item>
    implements $ItemCopyWith<$Res> {
  _$ItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? saleId = null,
    Object? productId = null,
    Object? product = null,
    Object? productVariationId = freezed,
    Object? productVariation = freezed,
    Object? productName = null,
    Object? variationName = freezed,
    Object? quantity = null,
    Object? unitPrice = null,
    Object? subtotal = null,
    Object? discountPerUnit = null,
    Object? discountType = null,
    Object? totalDiscount = null,
    Object? discountAmountExclusive = null,
    Object? taxableAmount = null,
    Object? taxRate = null,
    Object? taxAmount = null,
    Object? totalItemPrice = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      saleId: null == saleId
          ? _value.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as Product,
      productVariationId: freezed == productVariationId
          ? _value.productVariationId
          : productVariationId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      productVariation: freezed == productVariation
          ? _value.productVariation
          : productVariation // ignore: cast_nullable_to_non_nullable
              as dynamic,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      variationName: freezed == variationName
          ? _value.variationName
          : variationName // ignore: cast_nullable_to_non_nullable
              as dynamic,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      unitPrice: null == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as int,
      subtotal: null == subtotal
          ? _value.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as int,
      discountPerUnit: null == discountPerUnit
          ? _value.discountPerUnit
          : discountPerUnit // ignore: cast_nullable_to_non_nullable
              as int,
      discountType: null == discountType
          ? _value.discountType
          : discountType // ignore: cast_nullable_to_non_nullable
              as String,
      totalDiscount: null == totalDiscount
          ? _value.totalDiscount
          : totalDiscount // ignore: cast_nullable_to_non_nullable
              as int,
      discountAmountExclusive: null == discountAmountExclusive
          ? _value.discountAmountExclusive
          : discountAmountExclusive // ignore: cast_nullable_to_non_nullable
              as int,
      taxableAmount: null == taxableAmount
          ? _value.taxableAmount
          : taxableAmount // ignore: cast_nullable_to_non_nullable
              as int,
      taxRate: null == taxRate
          ? _value.taxRate
          : taxRate // ignore: cast_nullable_to_non_nullable
              as int,
      taxAmount: null == taxAmount
          ? _value.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as int,
      totalItemPrice: null == totalItemPrice
          ? _value.totalItemPrice
          : totalItemPrice // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ProductCopyWith<$Res> get product {
    return $ProductCopyWith<$Res>(_value.product, (value) {
      return _then(_value.copyWith(product: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ItemImplCopyWith<$Res> implements $ItemCopyWith<$Res> {
  factory _$$ItemImplCopyWith(
          _$ItemImpl value, $Res Function(_$ItemImpl) then) =
      __$$ItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "sale_id") int saleId,
      @JsonKey(name: "product_id") int productId,
      @JsonKey(name: "product") Product product,
      @JsonKey(name: "product_variation_id") dynamic productVariationId,
      @JsonKey(name: "product_variation") dynamic productVariation,
      @JsonKey(name: "product_name") String productName,
      @JsonKey(name: "variation_name") dynamic variationName,
      @JsonKey(name: "quantity") int quantity,
      @JsonKey(name: "unit_price") int unitPrice,
      @JsonKey(name: "subtotal") int subtotal,
      @JsonKey(name: "discount_per_unit") int discountPerUnit,
      @JsonKey(name: "discount_type") String discountType,
      @JsonKey(name: "total_discount") int totalDiscount,
      @JsonKey(name: "discount_amount_exclusive") int discountAmountExclusive,
      @JsonKey(name: "taxable_amount") int taxableAmount,
      @JsonKey(name: "tax_rate") int taxRate,
      @JsonKey(name: "tax_amount") int taxAmount,
      @JsonKey(name: "total_item_price") int totalItemPrice});

  @override
  $ProductCopyWith<$Res> get product;
}

/// @nodoc
class __$$ItemImplCopyWithImpl<$Res>
    extends _$ItemCopyWithImpl<$Res, _$ItemImpl>
    implements _$$ItemImplCopyWith<$Res> {
  __$$ItemImplCopyWithImpl(_$ItemImpl _value, $Res Function(_$ItemImpl) _then)
      : super(_value, _then);

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? saleId = null,
    Object? productId = null,
    Object? product = null,
    Object? productVariationId = freezed,
    Object? productVariation = freezed,
    Object? productName = null,
    Object? variationName = freezed,
    Object? quantity = null,
    Object? unitPrice = null,
    Object? subtotal = null,
    Object? discountPerUnit = null,
    Object? discountType = null,
    Object? totalDiscount = null,
    Object? discountAmountExclusive = null,
    Object? taxableAmount = null,
    Object? taxRate = null,
    Object? taxAmount = null,
    Object? totalItemPrice = null,
  }) {
    return _then(_$ItemImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      saleId: null == saleId
          ? _value.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _value.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as Product,
      productVariationId: freezed == productVariationId
          ? _value.productVariationId
          : productVariationId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      productVariation: freezed == productVariation
          ? _value.productVariation
          : productVariation // ignore: cast_nullable_to_non_nullable
              as dynamic,
      productName: null == productName
          ? _value.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      variationName: freezed == variationName
          ? _value.variationName
          : variationName // ignore: cast_nullable_to_non_nullable
              as dynamic,
      quantity: null == quantity
          ? _value.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as int,
      unitPrice: null == unitPrice
          ? _value.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as int,
      subtotal: null == subtotal
          ? _value.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as int,
      discountPerUnit: null == discountPerUnit
          ? _value.discountPerUnit
          : discountPerUnit // ignore: cast_nullable_to_non_nullable
              as int,
      discountType: null == discountType
          ? _value.discountType
          : discountType // ignore: cast_nullable_to_non_nullable
              as String,
      totalDiscount: null == totalDiscount
          ? _value.totalDiscount
          : totalDiscount // ignore: cast_nullable_to_non_nullable
              as int,
      discountAmountExclusive: null == discountAmountExclusive
          ? _value.discountAmountExclusive
          : discountAmountExclusive // ignore: cast_nullable_to_non_nullable
              as int,
      taxableAmount: null == taxableAmount
          ? _value.taxableAmount
          : taxableAmount // ignore: cast_nullable_to_non_nullable
              as int,
      taxRate: null == taxRate
          ? _value.taxRate
          : taxRate // ignore: cast_nullable_to_non_nullable
              as int,
      taxAmount: null == taxAmount
          ? _value.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as int,
      totalItemPrice: null == totalItemPrice
          ? _value.totalItemPrice
          : totalItemPrice // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ItemImpl implements _Item {
  const _$ItemImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "sale_id") required this.saleId,
      @JsonKey(name: "product_id") required this.productId,
      @JsonKey(name: "product") required this.product,
      @JsonKey(name: "product_variation_id") required this.productVariationId,
      @JsonKey(name: "product_variation") required this.productVariation,
      @JsonKey(name: "product_name") required this.productName,
      @JsonKey(name: "variation_name") required this.variationName,
      @JsonKey(name: "quantity") required this.quantity,
      @JsonKey(name: "unit_price") required this.unitPrice,
      @JsonKey(name: "subtotal") required this.subtotal,
      @JsonKey(name: "discount_per_unit") required this.discountPerUnit,
      @JsonKey(name: "discount_type") required this.discountType,
      @JsonKey(name: "total_discount") required this.totalDiscount,
      @JsonKey(name: "discount_amount_exclusive")
      required this.discountAmountExclusive,
      @JsonKey(name: "taxable_amount") required this.taxableAmount,
      @JsonKey(name: "tax_rate") required this.taxRate,
      @JsonKey(name: "tax_amount") required this.taxAmount,
      @JsonKey(name: "total_item_price") required this.totalItemPrice});

  factory _$ItemImpl.fromJson(Map<String, dynamic> json) =>
      _$$ItemImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "sale_id")
  final int saleId;
  @override
  @JsonKey(name: "product_id")
  final int productId;
  @override
  @JsonKey(name: "product")
  final Product product;
  @override
  @JsonKey(name: "product_variation_id")
  final dynamic productVariationId;
  @override
  @JsonKey(name: "product_variation")
  final dynamic productVariation;
  @override
  @JsonKey(name: "product_name")
  final String productName;
  @override
  @JsonKey(name: "variation_name")
  final dynamic variationName;
  @override
  @JsonKey(name: "quantity")
  final int quantity;
  @override
  @JsonKey(name: "unit_price")
  final int unitPrice;
  @override
  @JsonKey(name: "subtotal")
  final int subtotal;
  @override
  @JsonKey(name: "discount_per_unit")
  final int discountPerUnit;
  @override
  @JsonKey(name: "discount_type")
  final String discountType;
  @override
  @JsonKey(name: "total_discount")
  final int totalDiscount;
  @override
  @JsonKey(name: "discount_amount_exclusive")
  final int discountAmountExclusive;
  @override
  @JsonKey(name: "taxable_amount")
  final int taxableAmount;
  @override
  @JsonKey(name: "tax_rate")
  final int taxRate;
  @override
  @JsonKey(name: "tax_amount")
  final int taxAmount;
  @override
  @JsonKey(name: "total_item_price")
  final int totalItemPrice;

  @override
  String toString() {
    return 'Item(id: $id, saleId: $saleId, productId: $productId, product: $product, productVariationId: $productVariationId, productVariation: $productVariation, productName: $productName, variationName: $variationName, quantity: $quantity, unitPrice: $unitPrice, subtotal: $subtotal, discountPerUnit: $discountPerUnit, discountType: $discountType, totalDiscount: $totalDiscount, discountAmountExclusive: $discountAmountExclusive, taxableAmount: $taxableAmount, taxRate: $taxRate, taxAmount: $taxAmount, totalItemPrice: $totalItemPrice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.saleId, saleId) || other.saleId == saleId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.product, product) || other.product == product) &&
            const DeepCollectionEquality()
                .equals(other.productVariationId, productVariationId) &&
            const DeepCollectionEquality()
                .equals(other.productVariation, productVariation) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            const DeepCollectionEquality()
                .equals(other.variationName, variationName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.discountPerUnit, discountPerUnit) ||
                other.discountPerUnit == discountPerUnit) &&
            (identical(other.discountType, discountType) ||
                other.discountType == discountType) &&
            (identical(other.totalDiscount, totalDiscount) ||
                other.totalDiscount == totalDiscount) &&
            (identical(
                    other.discountAmountExclusive, discountAmountExclusive) ||
                other.discountAmountExclusive == discountAmountExclusive) &&
            (identical(other.taxableAmount, taxableAmount) ||
                other.taxableAmount == taxableAmount) &&
            (identical(other.taxRate, taxRate) || other.taxRate == taxRate) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.totalItemPrice, totalItemPrice) ||
                other.totalItemPrice == totalItemPrice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        saleId,
        productId,
        product,
        const DeepCollectionEquality().hash(productVariationId),
        const DeepCollectionEquality().hash(productVariation),
        productName,
        const DeepCollectionEquality().hash(variationName),
        quantity,
        unitPrice,
        subtotal,
        discountPerUnit,
        discountType,
        totalDiscount,
        discountAmountExclusive,
        taxableAmount,
        taxRate,
        taxAmount,
        totalItemPrice
      ]);

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ItemImplCopyWith<_$ItemImpl> get copyWith =>
      __$$ItemImplCopyWithImpl<_$ItemImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ItemImplToJson(
      this,
    );
  }
}

abstract class _Item implements Item {
  const factory _Item(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "sale_id") required final int saleId,
      @JsonKey(name: "product_id") required final int productId,
      @JsonKey(name: "product") required final Product product,
      @JsonKey(name: "product_variation_id")
      required final dynamic productVariationId,
      @JsonKey(name: "product_variation")
      required final dynamic productVariation,
      @JsonKey(name: "product_name") required final String productName,
      @JsonKey(name: "variation_name") required final dynamic variationName,
      @JsonKey(name: "quantity") required final int quantity,
      @JsonKey(name: "unit_price") required final int unitPrice,
      @JsonKey(name: "subtotal") required final int subtotal,
      @JsonKey(name: "discount_per_unit") required final int discountPerUnit,
      @JsonKey(name: "discount_type") required final String discountType,
      @JsonKey(name: "total_discount") required final int totalDiscount,
      @JsonKey(name: "discount_amount_exclusive")
      required final int discountAmountExclusive,
      @JsonKey(name: "taxable_amount") required final int taxableAmount,
      @JsonKey(name: "tax_rate") required final int taxRate,
      @JsonKey(name: "tax_amount") required final int taxAmount,
      @JsonKey(name: "total_item_price")
      required final int totalItemPrice}) = _$ItemImpl;

  factory _Item.fromJson(Map<String, dynamic> json) = _$ItemImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "sale_id")
  int get saleId;
  @override
  @JsonKey(name: "product_id")
  int get productId;
  @override
  @JsonKey(name: "product")
  Product get product;
  @override
  @JsonKey(name: "product_variation_id")
  dynamic get productVariationId;
  @override
  @JsonKey(name: "product_variation")
  dynamic get productVariation;
  @override
  @JsonKey(name: "product_name")
  String get productName;
  @override
  @JsonKey(name: "variation_name")
  dynamic get variationName;
  @override
  @JsonKey(name: "quantity")
  int get quantity;
  @override
  @JsonKey(name: "unit_price")
  int get unitPrice;
  @override
  @JsonKey(name: "subtotal")
  int get subtotal;
  @override
  @JsonKey(name: "discount_per_unit")
  int get discountPerUnit;
  @override
  @JsonKey(name: "discount_type")
  String get discountType;
  @override
  @JsonKey(name: "total_discount")
  int get totalDiscount;
  @override
  @JsonKey(name: "discount_amount_exclusive")
  int get discountAmountExclusive;
  @override
  @JsonKey(name: "taxable_amount")
  int get taxableAmount;
  @override
  @JsonKey(name: "tax_rate")
  int get taxRate;
  @override
  @JsonKey(name: "tax_amount")
  int get taxAmount;
  @override
  @JsonKey(name: "total_item_price")
  int get totalItemPrice;

  /// Create a copy of Item
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ItemImplCopyWith<_$ItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Product _$ProductFromJson(Map<String, dynamic> json) {
  return _Product.fromJson(json);
}

/// @nodoc
mixin _$Product {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "sku")
  String? get sku => throw _privateConstructorUsedError;
  @JsonKey(name: "barcode")
  String get barcode => throw _privateConstructorUsedError;
  @JsonKey(name: "is_weighted")
  bool get isWeighted => throw _privateConstructorUsedError;
  @JsonKey(name: "retail_selling_price")
  int get retailSellingPrice => throw _privateConstructorUsedError;
  @JsonKey(name: "retail_tax_rate")
  String get retailTaxRate => throw _privateConstructorUsedError;
  @JsonKey(name: "retail_tax_rate_label")
  String get retailTaxRateLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "retail_currency")
  String get retailCurrency => throw _privateConstructorUsedError;
  @JsonKey(name: "retail_currency_label")
  String get retailCurrencyLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "unit_code")
  String get unitCode => throw _privateConstructorUsedError;
  @JsonKey(name: "unit_label")
  String get unitLabel => throw _privateConstructorUsedError;

  /// Serializes this Product to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ProductCopyWith<Product> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductCopyWith<$Res> {
  factory $ProductCopyWith(Product value, $Res Function(Product) then) =
      _$ProductCopyWithImpl<$Res, Product>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "sku") String? sku,
      @JsonKey(name: "barcode") String barcode,
      @JsonKey(name: "is_weighted") bool isWeighted,
      @JsonKey(name: "retail_selling_price") int retailSellingPrice,
      @JsonKey(name: "retail_tax_rate") String retailTaxRate,
      @JsonKey(name: "retail_tax_rate_label") String retailTaxRateLabel,
      @JsonKey(name: "retail_currency") String retailCurrency,
      @JsonKey(name: "retail_currency_label") String retailCurrencyLabel,
      @JsonKey(name: "unit_code") String unitCode,
      @JsonKey(name: "unit_label") String unitLabel});
}

/// @nodoc
class _$ProductCopyWithImpl<$Res, $Val extends Product>
    implements $ProductCopyWith<$Res> {
  _$ProductCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? sku = freezed,
    Object? barcode = null,
    Object? isWeighted = null,
    Object? retailSellingPrice = null,
    Object? retailTaxRate = null,
    Object? retailTaxRateLabel = null,
    Object? retailCurrency = null,
    Object? retailCurrencyLabel = null,
    Object? unitCode = null,
    Object? unitLabel = null,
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
      barcode: null == barcode
          ? _value.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as String,
      isWeighted: null == isWeighted
          ? _value.isWeighted
          : isWeighted // ignore: cast_nullable_to_non_nullable
              as bool,
      retailSellingPrice: null == retailSellingPrice
          ? _value.retailSellingPrice
          : retailSellingPrice // ignore: cast_nullable_to_non_nullable
              as int,
      retailTaxRate: null == retailTaxRate
          ? _value.retailTaxRate
          : retailTaxRate // ignore: cast_nullable_to_non_nullable
              as String,
      retailTaxRateLabel: null == retailTaxRateLabel
          ? _value.retailTaxRateLabel
          : retailTaxRateLabel // ignore: cast_nullable_to_non_nullable
              as String,
      retailCurrency: null == retailCurrency
          ? _value.retailCurrency
          : retailCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      retailCurrencyLabel: null == retailCurrencyLabel
          ? _value.retailCurrencyLabel
          : retailCurrencyLabel // ignore: cast_nullable_to_non_nullable
              as String,
      unitCode: null == unitCode
          ? _value.unitCode
          : unitCode // ignore: cast_nullable_to_non_nullable
              as String,
      unitLabel: null == unitLabel
          ? _value.unitLabel
          : unitLabel // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProductImplCopyWith<$Res> implements $ProductCopyWith<$Res> {
  factory _$$ProductImplCopyWith(
          _$ProductImpl value, $Res Function(_$ProductImpl) then) =
      __$$ProductImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "sku") String? sku,
      @JsonKey(name: "barcode") String barcode,
      @JsonKey(name: "is_weighted") bool isWeighted,
      @JsonKey(name: "retail_selling_price") int retailSellingPrice,
      @JsonKey(name: "retail_tax_rate") String retailTaxRate,
      @JsonKey(name: "retail_tax_rate_label") String retailTaxRateLabel,
      @JsonKey(name: "retail_currency") String retailCurrency,
      @JsonKey(name: "retail_currency_label") String retailCurrencyLabel,
      @JsonKey(name: "unit_code") String unitCode,
      @JsonKey(name: "unit_label") String unitLabel});
}

/// @nodoc
class __$$ProductImplCopyWithImpl<$Res>
    extends _$ProductCopyWithImpl<$Res, _$ProductImpl>
    implements _$$ProductImplCopyWith<$Res> {
  __$$ProductImplCopyWithImpl(
      _$ProductImpl _value, $Res Function(_$ProductImpl) _then)
      : super(_value, _then);

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? sku = freezed,
    Object? barcode = null,
    Object? isWeighted = null,
    Object? retailSellingPrice = null,
    Object? retailTaxRate = null,
    Object? retailTaxRateLabel = null,
    Object? retailCurrency = null,
    Object? retailCurrencyLabel = null,
    Object? unitCode = null,
    Object? unitLabel = null,
  }) {
    return _then(_$ProductImpl(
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
      barcode: null == barcode
          ? _value.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as String,
      isWeighted: null == isWeighted
          ? _value.isWeighted
          : isWeighted // ignore: cast_nullable_to_non_nullable
              as bool,
      retailSellingPrice: null == retailSellingPrice
          ? _value.retailSellingPrice
          : retailSellingPrice // ignore: cast_nullable_to_non_nullable
              as int,
      retailTaxRate: null == retailTaxRate
          ? _value.retailTaxRate
          : retailTaxRate // ignore: cast_nullable_to_non_nullable
              as String,
      retailTaxRateLabel: null == retailTaxRateLabel
          ? _value.retailTaxRateLabel
          : retailTaxRateLabel // ignore: cast_nullable_to_non_nullable
              as String,
      retailCurrency: null == retailCurrency
          ? _value.retailCurrency
          : retailCurrency // ignore: cast_nullable_to_non_nullable
              as String,
      retailCurrencyLabel: null == retailCurrencyLabel
          ? _value.retailCurrencyLabel
          : retailCurrencyLabel // ignore: cast_nullable_to_non_nullable
              as String,
      unitCode: null == unitCode
          ? _value.unitCode
          : unitCode // ignore: cast_nullable_to_non_nullable
              as String,
      unitLabel: null == unitLabel
          ? _value.unitLabel
          : unitLabel // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProductImpl implements _Product {
  const _$ProductImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "sku") required this.sku,
      @JsonKey(name: "barcode") required this.barcode,
      @JsonKey(name: "is_weighted") required this.isWeighted,
      @JsonKey(name: "retail_selling_price") required this.retailSellingPrice,
      @JsonKey(name: "retail_tax_rate") required this.retailTaxRate,
      @JsonKey(name: "retail_tax_rate_label") required this.retailTaxRateLabel,
      @JsonKey(name: "retail_currency") required this.retailCurrency,
      @JsonKey(name: "retail_currency_label") required this.retailCurrencyLabel,
      @JsonKey(name: "unit_code") required this.unitCode,
      @JsonKey(name: "unit_label") required this.unitLabel});

  factory _$ProductImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProductImplFromJson(json);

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
  final String barcode;
  @override
  @JsonKey(name: "is_weighted")
  final bool isWeighted;
  @override
  @JsonKey(name: "retail_selling_price")
  final int retailSellingPrice;
  @override
  @JsonKey(name: "retail_tax_rate")
  final String retailTaxRate;
  @override
  @JsonKey(name: "retail_tax_rate_label")
  final String retailTaxRateLabel;
  @override
  @JsonKey(name: "retail_currency")
  final String retailCurrency;
  @override
  @JsonKey(name: "retail_currency_label")
  final String retailCurrencyLabel;
  @override
  @JsonKey(name: "unit_code")
  final String unitCode;
  @override
  @JsonKey(name: "unit_label")
  final String unitLabel;

  @override
  String toString() {
    return 'Product(id: $id, name: $name, sku: $sku, barcode: $barcode, isWeighted: $isWeighted, retailSellingPrice: $retailSellingPrice, retailTaxRate: $retailTaxRate, retailTaxRateLabel: $retailTaxRateLabel, retailCurrency: $retailCurrency, retailCurrencyLabel: $retailCurrencyLabel, unitCode: $unitCode, unitLabel: $unitLabel)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.sku, sku) || other.sku == sku) &&
            (identical(other.barcode, barcode) || other.barcode == barcode) &&
            (identical(other.isWeighted, isWeighted) ||
                other.isWeighted == isWeighted) &&
            (identical(other.retailSellingPrice, retailSellingPrice) ||
                other.retailSellingPrice == retailSellingPrice) &&
            (identical(other.retailTaxRate, retailTaxRate) ||
                other.retailTaxRate == retailTaxRate) &&
            (identical(other.retailTaxRateLabel, retailTaxRateLabel) ||
                other.retailTaxRateLabel == retailTaxRateLabel) &&
            (identical(other.retailCurrency, retailCurrency) ||
                other.retailCurrency == retailCurrency) &&
            (identical(other.retailCurrencyLabel, retailCurrencyLabel) ||
                other.retailCurrencyLabel == retailCurrencyLabel) &&
            (identical(other.unitCode, unitCode) ||
                other.unitCode == unitCode) &&
            (identical(other.unitLabel, unitLabel) ||
                other.unitLabel == unitLabel));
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
      retailSellingPrice,
      retailTaxRate,
      retailTaxRateLabel,
      retailCurrency,
      retailCurrencyLabel,
      unitCode,
      unitLabel);

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductImplCopyWith<_$ProductImpl> get copyWith =>
      __$$ProductImplCopyWithImpl<_$ProductImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProductImplToJson(
      this,
    );
  }
}

abstract class _Product implements Product {
  const factory _Product(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "sku") required final String? sku,
      @JsonKey(name: "barcode") required final String barcode,
      @JsonKey(name: "is_weighted") required final bool isWeighted,
      @JsonKey(name: "retail_selling_price")
      required final int retailSellingPrice,
      @JsonKey(name: "retail_tax_rate") required final String retailTaxRate,
      @JsonKey(name: "retail_tax_rate_label")
      required final String retailTaxRateLabel,
      @JsonKey(name: "retail_currency") required final String retailCurrency,
      @JsonKey(name: "retail_currency_label")
      required final String retailCurrencyLabel,
      @JsonKey(name: "unit_code") required final String unitCode,
      @JsonKey(name: "unit_label")
      required final String unitLabel}) = _$ProductImpl;

  factory _Product.fromJson(Map<String, dynamic> json) = _$ProductImpl.fromJson;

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
  String get barcode;
  @override
  @JsonKey(name: "is_weighted")
  bool get isWeighted;
  @override
  @JsonKey(name: "retail_selling_price")
  int get retailSellingPrice;
  @override
  @JsonKey(name: "retail_tax_rate")
  String get retailTaxRate;
  @override
  @JsonKey(name: "retail_tax_rate_label")
  String get retailTaxRateLabel;
  @override
  @JsonKey(name: "retail_currency")
  String get retailCurrency;
  @override
  @JsonKey(name: "retail_currency_label")
  String get retailCurrencyLabel;
  @override
  @JsonKey(name: "unit_code")
  String get unitCode;
  @override
  @JsonKey(name: "unit_label")
  String get unitLabel;

  /// Create a copy of Product
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ProductImplCopyWith<_$ProductImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DataUser _$DataUserFromJson(Map<String, dynamic> json) {
  return _DataUser.fromJson(json);
}

/// @nodoc
mixin _$DataUser {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "email")
  String get email => throw _privateConstructorUsedError;

  /// Serializes this DataUser to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DataUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DataUserCopyWith<DataUser> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DataUserCopyWith<$Res> {
  factory $DataUserCopyWith(DataUser value, $Res Function(DataUser) then) =
      _$DataUserCopyWithImpl<$Res, DataUser>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "email") String email});
}

/// @nodoc
class _$DataUserCopyWithImpl<$Res, $Val extends DataUser>
    implements $DataUserCopyWith<$Res> {
  _$DataUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DataUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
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
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DataUserImplCopyWith<$Res>
    implements $DataUserCopyWith<$Res> {
  factory _$$DataUserImplCopyWith(
          _$DataUserImpl value, $Res Function(_$DataUserImpl) then) =
      __$$DataUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "email") String email});
}

/// @nodoc
class __$$DataUserImplCopyWithImpl<$Res>
    extends _$DataUserCopyWithImpl<$Res, _$DataUserImpl>
    implements _$$DataUserImplCopyWith<$Res> {
  __$$DataUserImplCopyWithImpl(
      _$DataUserImpl _value, $Res Function(_$DataUserImpl) _then)
      : super(_value, _then);

  /// Create a copy of DataUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
  }) {
    return _then(_$DataUserImpl(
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
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DataUserImpl implements _DataUser {
  const _$DataUserImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "email") required this.email});

  factory _$DataUserImpl.fromJson(Map<String, dynamic> json) =>
      _$$DataUserImplFromJson(json);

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
  String toString() {
    return 'DataUser(id: $id, name: $name, email: $email)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DataUserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, email);

  /// Create a copy of DataUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DataUserImplCopyWith<_$DataUserImpl> get copyWith =>
      __$$DataUserImplCopyWithImpl<_$DataUserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DataUserImplToJson(
      this,
    );
  }
}

abstract class _DataUser implements DataUser {
  const factory _DataUser(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "name") required final String name,
      @JsonKey(name: "email") required final String email}) = _$DataUserImpl;

  factory _DataUser.fromJson(Map<String, dynamic> json) =
      _$DataUserImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "email")
  String get email;

  /// Create a copy of DataUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DataUserImplCopyWith<_$DataUserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RetailSalesDetailModelUser _$RetailSalesDetailModelUserFromJson(
    Map<String, dynamic> json) {
  return _RetailSalesDetailModelUser.fromJson(json);
}

/// @nodoc
mixin _$RetailSalesDetailModelUser {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "email")
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: "phone_number")
  String get phoneNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "avatar_url")
  String get avatarUrl => throw _privateConstructorUsedError;
  @JsonKey(name: "email_verified_at")
  dynamic get emailVerifiedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "roles")
  List<String> get roles => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "company")
  Company get company => throw _privateConstructorUsedError;

  /// Serializes this RetailSalesDetailModelUser to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RetailSalesDetailModelUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RetailSalesDetailModelUserCopyWith<RetailSalesDetailModelUser>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RetailSalesDetailModelUserCopyWith<$Res> {
  factory $RetailSalesDetailModelUserCopyWith(RetailSalesDetailModelUser value,
          $Res Function(RetailSalesDetailModelUser) then) =
      _$RetailSalesDetailModelUserCopyWithImpl<$Res,
          RetailSalesDetailModelUser>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "email") String email,
      @JsonKey(name: "phone_number") String phoneNumber,
      @JsonKey(name: "avatar_url") String avatarUrl,
      @JsonKey(name: "email_verified_at") dynamic emailVerifiedAt,
      @JsonKey(name: "roles") List<String> roles,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "company") Company company});

  $CompanyCopyWith<$Res> get company;
}

/// @nodoc
class _$RetailSalesDetailModelUserCopyWithImpl<$Res,
        $Val extends RetailSalesDetailModelUser>
    implements $RetailSalesDetailModelUserCopyWith<$Res> {
  _$RetailSalesDetailModelUserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RetailSalesDetailModelUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? phoneNumber = null,
    Object? avatarUrl = null,
    Object? emailVerifiedAt = freezed,
    Object? roles = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? company = null,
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
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      avatarUrl: null == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String,
      emailVerifiedAt: freezed == emailVerifiedAt
          ? _value.emailVerifiedAt
          : emailVerifiedAt // ignore: cast_nullable_to_non_nullable
              as dynamic,
      roles: null == roles
          ? _value.roles
          : roles // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      company: null == company
          ? _value.company
          : company // ignore: cast_nullable_to_non_nullable
              as Company,
    ) as $Val);
  }

  /// Create a copy of RetailSalesDetailModelUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CompanyCopyWith<$Res> get company {
    return $CompanyCopyWith<$Res>(_value.company, (value) {
      return _then(_value.copyWith(company: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RetailSalesDetailModelUserImplCopyWith<$Res>
    implements $RetailSalesDetailModelUserCopyWith<$Res> {
  factory _$$RetailSalesDetailModelUserImplCopyWith(
          _$RetailSalesDetailModelUserImpl value,
          $Res Function(_$RetailSalesDetailModelUserImpl) then) =
      __$$RetailSalesDetailModelUserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "email") String email,
      @JsonKey(name: "phone_number") String phoneNumber,
      @JsonKey(name: "avatar_url") String avatarUrl,
      @JsonKey(name: "email_verified_at") dynamic emailVerifiedAt,
      @JsonKey(name: "roles") List<String> roles,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "company") Company company});

  @override
  $CompanyCopyWith<$Res> get company;
}

/// @nodoc
class __$$RetailSalesDetailModelUserImplCopyWithImpl<$Res>
    extends _$RetailSalesDetailModelUserCopyWithImpl<$Res,
        _$RetailSalesDetailModelUserImpl>
    implements _$$RetailSalesDetailModelUserImplCopyWith<$Res> {
  __$$RetailSalesDetailModelUserImplCopyWithImpl(
      _$RetailSalesDetailModelUserImpl _value,
      $Res Function(_$RetailSalesDetailModelUserImpl) _then)
      : super(_value, _then);

  /// Create a copy of RetailSalesDetailModelUser
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? phoneNumber = null,
    Object? avatarUrl = null,
    Object? emailVerifiedAt = freezed,
    Object? roles = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? company = null,
  }) {
    return _then(_$RetailSalesDetailModelUserImpl(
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
      phoneNumber: null == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String,
      avatarUrl: null == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String,
      emailVerifiedAt: freezed == emailVerifiedAt
          ? _value.emailVerifiedAt
          : emailVerifiedAt // ignore: cast_nullable_to_non_nullable
              as dynamic,
      roles: null == roles
          ? _value._roles
          : roles // ignore: cast_nullable_to_non_nullable
              as List<String>,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      company: null == company
          ? _value.company
          : company // ignore: cast_nullable_to_non_nullable
              as Company,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RetailSalesDetailModelUserImpl implements _RetailSalesDetailModelUser {
  const _$RetailSalesDetailModelUserImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "email") required this.email,
      @JsonKey(name: "phone_number") required this.phoneNumber,
      @JsonKey(name: "avatar_url") required this.avatarUrl,
      @JsonKey(name: "email_verified_at") required this.emailVerifiedAt,
      @JsonKey(name: "roles") required final List<String> roles,
      @JsonKey(name: "created_at") required this.createdAt,
      @JsonKey(name: "updated_at") required this.updatedAt,
      @JsonKey(name: "company") required this.company})
      : _roles = roles;

  factory _$RetailSalesDetailModelUserImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$RetailSalesDetailModelUserImplFromJson(json);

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
  @JsonKey(name: "phone_number")
  final String phoneNumber;
  @override
  @JsonKey(name: "avatar_url")
  final String avatarUrl;
  @override
  @JsonKey(name: "email_verified_at")
  final dynamic emailVerifiedAt;
  final List<String> _roles;
  @override
  @JsonKey(name: "roles")
  List<String> get roles {
    if (_roles is EqualUnmodifiableListView) return _roles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_roles);
  }

  @override
  @JsonKey(name: "created_at")
  final DateTime createdAt;
  @override
  @JsonKey(name: "updated_at")
  final DateTime updatedAt;
  @override
  @JsonKey(name: "company")
  final Company company;

  @override
  String toString() {
    return 'RetailSalesDetailModelUser(id: $id, name: $name, email: $email, phoneNumber: $phoneNumber, avatarUrl: $avatarUrl, emailVerifiedAt: $emailVerifiedAt, roles: $roles, createdAt: $createdAt, updatedAt: $updatedAt, company: $company)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RetailSalesDetailModelUserImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            const DeepCollectionEquality()
                .equals(other.emailVerifiedAt, emailVerifiedAt) &&
            const DeepCollectionEquality().equals(other._roles, _roles) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.company, company) || other.company == company));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      email,
      phoneNumber,
      avatarUrl,
      const DeepCollectionEquality().hash(emailVerifiedAt),
      const DeepCollectionEquality().hash(_roles),
      createdAt,
      updatedAt,
      company);

  /// Create a copy of RetailSalesDetailModelUser
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RetailSalesDetailModelUserImplCopyWith<_$RetailSalesDetailModelUserImpl>
      get copyWith => __$$RetailSalesDetailModelUserImplCopyWithImpl<
          _$RetailSalesDetailModelUserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RetailSalesDetailModelUserImplToJson(
      this,
    );
  }
}

abstract class _RetailSalesDetailModelUser
    implements RetailSalesDetailModelUser {
  const factory _RetailSalesDetailModelUser(
          {@JsonKey(name: "id") required final int id,
          @JsonKey(name: "name") required final String name,
          @JsonKey(name: "email") required final String email,
          @JsonKey(name: "phone_number") required final String phoneNumber,
          @JsonKey(name: "avatar_url") required final String avatarUrl,
          @JsonKey(name: "email_verified_at")
          required final dynamic emailVerifiedAt,
          @JsonKey(name: "roles") required final List<String> roles,
          @JsonKey(name: "created_at") required final DateTime createdAt,
          @JsonKey(name: "updated_at") required final DateTime updatedAt,
          @JsonKey(name: "company") required final Company company}) =
      _$RetailSalesDetailModelUserImpl;

  factory _RetailSalesDetailModelUser.fromJson(Map<String, dynamic> json) =
      _$RetailSalesDetailModelUserImpl.fromJson;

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
  @JsonKey(name: "phone_number")
  String get phoneNumber;
  @override
  @JsonKey(name: "avatar_url")
  String get avatarUrl;
  @override
  @JsonKey(name: "email_verified_at")
  dynamic get emailVerifiedAt;
  @override
  @JsonKey(name: "roles")
  List<String> get roles;
  @override
  @JsonKey(name: "created_at")
  DateTime get createdAt;
  @override
  @JsonKey(name: "updated_at")
  DateTime get updatedAt;
  @override
  @JsonKey(name: "company")
  Company get company;

  /// Create a copy of RetailSalesDetailModelUser
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RetailSalesDetailModelUserImplCopyWith<_$RetailSalesDetailModelUserImpl>
      get copyWith => throw _privateConstructorUsedError;
}

Company _$CompanyFromJson(Map<String, dynamic> json) {
  return _Company.fromJson(json);
}

/// @nodoc
mixin _$Company {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "name")
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: "trade_name")
  dynamic get tradeName => throw _privateConstructorUsedError;
  @JsonKey(name: "tax_number")
  dynamic get taxNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "tax_office")
  dynamic get taxOffice => throw _privateConstructorUsedError;
  @JsonKey(name: "phone")
  String get phone => throw _privateConstructorUsedError;
  @JsonKey(name: "email")
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: "address")
  dynamic get address => throw _privateConstructorUsedError;
  @JsonKey(name: "is_active")
  dynamic get isActive => throw _privateConstructorUsedError;

  /// Serializes this Company to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Company
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CompanyCopyWith<Company> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CompanyCopyWith<$Res> {
  factory $CompanyCopyWith(Company value, $Res Function(Company) then) =
      _$CompanyCopyWithImpl<$Res, Company>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "trade_name") dynamic tradeName,
      @JsonKey(name: "tax_number") dynamic taxNumber,
      @JsonKey(name: "tax_office") dynamic taxOffice,
      @JsonKey(name: "phone") String phone,
      @JsonKey(name: "email") String email,
      @JsonKey(name: "address") dynamic address,
      @JsonKey(name: "is_active") dynamic isActive});
}

/// @nodoc
class _$CompanyCopyWithImpl<$Res, $Val extends Company>
    implements $CompanyCopyWith<$Res> {
  _$CompanyCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Company
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? tradeName = freezed,
    Object? taxNumber = freezed,
    Object? taxOffice = freezed,
    Object? phone = null,
    Object? email = null,
    Object? address = freezed,
    Object? isActive = freezed,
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
      tradeName: freezed == tradeName
          ? _value.tradeName
          : tradeName // ignore: cast_nullable_to_non_nullable
              as dynamic,
      taxNumber: freezed == taxNumber
          ? _value.taxNumber
          : taxNumber // ignore: cast_nullable_to_non_nullable
              as dynamic,
      taxOffice: freezed == taxOffice
          ? _value.taxOffice
          : taxOffice // ignore: cast_nullable_to_non_nullable
              as dynamic,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CompanyImplCopyWith<$Res> implements $CompanyCopyWith<$Res> {
  factory _$$CompanyImplCopyWith(
          _$CompanyImpl value, $Res Function(_$CompanyImpl) then) =
      __$$CompanyImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "name") String name,
      @JsonKey(name: "trade_name") dynamic tradeName,
      @JsonKey(name: "tax_number") dynamic taxNumber,
      @JsonKey(name: "tax_office") dynamic taxOffice,
      @JsonKey(name: "phone") String phone,
      @JsonKey(name: "email") String email,
      @JsonKey(name: "address") dynamic address,
      @JsonKey(name: "is_active") dynamic isActive});
}

/// @nodoc
class __$$CompanyImplCopyWithImpl<$Res>
    extends _$CompanyCopyWithImpl<$Res, _$CompanyImpl>
    implements _$$CompanyImplCopyWith<$Res> {
  __$$CompanyImplCopyWithImpl(
      _$CompanyImpl _value, $Res Function(_$CompanyImpl) _then)
      : super(_value, _then);

  /// Create a copy of Company
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? tradeName = freezed,
    Object? taxNumber = freezed,
    Object? taxOffice = freezed,
    Object? phone = null,
    Object? email = null,
    Object? address = freezed,
    Object? isActive = freezed,
  }) {
    return _then(_$CompanyImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      tradeName: freezed == tradeName
          ? _value.tradeName
          : tradeName // ignore: cast_nullable_to_non_nullable
              as dynamic,
      taxNumber: freezed == taxNumber
          ? _value.taxNumber
          : taxNumber // ignore: cast_nullable_to_non_nullable
              as dynamic,
      taxOffice: freezed == taxOffice
          ? _value.taxOffice
          : taxOffice // ignore: cast_nullable_to_non_nullable
              as dynamic,
      phone: null == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      address: freezed == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as dynamic,
      isActive: freezed == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as dynamic,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CompanyImpl implements _Company {
  const _$CompanyImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "trade_name") required this.tradeName,
      @JsonKey(name: "tax_number") required this.taxNumber,
      @JsonKey(name: "tax_office") required this.taxOffice,
      @JsonKey(name: "phone") required this.phone,
      @JsonKey(name: "email") required this.email,
      @JsonKey(name: "address") required this.address,
      @JsonKey(name: "is_active") required this.isActive});

  factory _$CompanyImpl.fromJson(Map<String, dynamic> json) =>
      _$$CompanyImplFromJson(json);

  @override
  @JsonKey(name: "id")
  final int id;
  @override
  @JsonKey(name: "name")
  final String name;
  @override
  @JsonKey(name: "trade_name")
  final dynamic tradeName;
  @override
  @JsonKey(name: "tax_number")
  final dynamic taxNumber;
  @override
  @JsonKey(name: "tax_office")
  final dynamic taxOffice;
  @override
  @JsonKey(name: "phone")
  final String phone;
  @override
  @JsonKey(name: "email")
  final String email;
  @override
  @JsonKey(name: "address")
  final dynamic address;
  @override
  @JsonKey(name: "is_active")
  final dynamic isActive;

  @override
  String toString() {
    return 'Company(id: $id, name: $name, tradeName: $tradeName, taxNumber: $taxNumber, taxOffice: $taxOffice, phone: $phone, email: $email, address: $address, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CompanyImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other.tradeName, tradeName) &&
            const DeepCollectionEquality().equals(other.taxNumber, taxNumber) &&
            const DeepCollectionEquality().equals(other.taxOffice, taxOffice) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.email, email) || other.email == email) &&
            const DeepCollectionEquality().equals(other.address, address) &&
            const DeepCollectionEquality().equals(other.isActive, isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      const DeepCollectionEquality().hash(tradeName),
      const DeepCollectionEquality().hash(taxNumber),
      const DeepCollectionEquality().hash(taxOffice),
      phone,
      email,
      const DeepCollectionEquality().hash(address),
      const DeepCollectionEquality().hash(isActive));

  /// Create a copy of Company
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CompanyImplCopyWith<_$CompanyImpl> get copyWith =>
      __$$CompanyImplCopyWithImpl<_$CompanyImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CompanyImplToJson(
      this,
    );
  }
}

abstract class _Company implements Company {
  const factory _Company(
          {@JsonKey(name: "id") required final int id,
          @JsonKey(name: "name") required final String name,
          @JsonKey(name: "trade_name") required final dynamic tradeName,
          @JsonKey(name: "tax_number") required final dynamic taxNumber,
          @JsonKey(name: "tax_office") required final dynamic taxOffice,
          @JsonKey(name: "phone") required final String phone,
          @JsonKey(name: "email") required final String email,
          @JsonKey(name: "address") required final dynamic address,
          @JsonKey(name: "is_active") required final dynamic isActive}) =
      _$CompanyImpl;

  factory _Company.fromJson(Map<String, dynamic> json) = _$CompanyImpl.fromJson;

  @override
  @JsonKey(name: "id")
  int get id;
  @override
  @JsonKey(name: "name")
  String get name;
  @override
  @JsonKey(name: "trade_name")
  dynamic get tradeName;
  @override
  @JsonKey(name: "tax_number")
  dynamic get taxNumber;
  @override
  @JsonKey(name: "tax_office")
  dynamic get taxOffice;
  @override
  @JsonKey(name: "phone")
  String get phone;
  @override
  @JsonKey(name: "email")
  String get email;
  @override
  @JsonKey(name: "address")
  dynamic get address;
  @override
  @JsonKey(name: "is_active")
  dynamic get isActive;

  /// Create a copy of Company
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CompanyImplCopyWith<_$CompanyImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
