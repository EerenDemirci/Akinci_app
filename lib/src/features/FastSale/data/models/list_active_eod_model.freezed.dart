// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_active_eod_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ListActiveEodModel _$ListActiveEodModelFromJson(Map<String, dynamic> json) {
  return _ListActiveEodModel.fromJson(json);
}

/// @nodoc
mixin _$ListActiveEodModel {
  @JsonKey(name: "id")
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: "company_id")
  int get companyId => throw _privateConstructorUsedError;
  @JsonKey(name: "branch_id")
  int get branchId => throw _privateConstructorUsedError;
  @JsonKey(name: "cash_box_id")
  int get cashBoxId => throw _privateConstructorUsedError;
  @JsonKey(name: "cash_box_name")
  String get cashBoxName => throw _privateConstructorUsedError;
  @JsonKey(name: "opened_by_user_id")
  int get openedByUserId => throw _privateConstructorUsedError;
  @JsonKey(name: "opened_by_user_name")
  String get openedByUserName => throw _privateConstructorUsedError;
  @JsonKey(name: "closed_by_user_id")
  dynamic get closedByUserId => throw _privateConstructorUsedError;
  @JsonKey(name: "closed_by_user_name")
  dynamic get closedByUserName => throw _privateConstructorUsedError;
  @JsonKey(name: "session_date")
  DateTime get sessionDate => throw _privateConstructorUsedError;
  @JsonKey(name: "opened_at")
  DateTime get openedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "closed_at")
  dynamic get closedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "opened_at_display")
  String? get openedAtDisplay => throw _privateConstructorUsedError;
  @JsonKey(name: "closed_at_display")
  dynamic get closedAtDisplay => throw _privateConstructorUsedError;
  @JsonKey(name: "status")
  String get status => throw _privateConstructorUsedError;
  @JsonKey(name: "status_label")
  String get statusLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "opening_balance")
  String get openingBalance => throw _privateConstructorUsedError;
  @JsonKey(name: "calculated_cash_sales")
  String get calculatedCashSales => throw _privateConstructorUsedError;
  @JsonKey(name: "calculated_card_sales")
  String get calculatedCardSales => throw _privateConstructorUsedError;
  @JsonKey(name: "calculated_other_payments_total")
  String get calculatedOtherPaymentsTotal => throw _privateConstructorUsedError;
  @JsonKey(name: "calculated_total_sales")
  String get calculatedTotalSales => throw _privateConstructorUsedError;
  @JsonKey(name: "calculated_cash_refunds")
  String get calculatedCashRefunds => throw _privateConstructorUsedError;
  @JsonKey(name: "calculated_card_refunds")
  String get calculatedCardRefunds => throw _privateConstructorUsedError;
  @JsonKey(name: "calculated_total_refunds")
  String get calculatedTotalRefunds => throw _privateConstructorUsedError;
  @JsonKey(name: "expected_closing_balance")
  double get expectedClosingBalance => throw _privateConstructorUsedError;
  @JsonKey(name: "actual_closing_balance")
  dynamic get actualClosingBalance => throw _privateConstructorUsedError;
  @JsonKey(name: "discrepancy_amount")
  dynamic get discrepancyAmount => throw _privateConstructorUsedError;
  @JsonKey(name: "total_transactions_count")
  int get totalTransactionsCount => throw _privateConstructorUsedError;
  @JsonKey(name: "notes_opening")
  dynamic get notesOpening => throw _privateConstructorUsedError;
  @JsonKey(name: "notes_closing")
  dynamic get notesClosing => throw _privateConstructorUsedError;
  @JsonKey(name: "currency")
  String get currency => throw _privateConstructorUsedError;
  @JsonKey(name: "currency_label")
  String get currencyLabel => throw _privateConstructorUsedError;
  @JsonKey(name: "currency_symbol")
  String get currencySymbol => throw _privateConstructorUsedError;
  @JsonKey(name: "created_at")
  DateTime get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: "updated_at")
  DateTime get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: "sales")
  dynamic get sales => throw _privateConstructorUsedError;
  @JsonKey(name: "reportDownloadUrl")
  String? get reportDownloadUrl => throw _privateConstructorUsedError;

  /// Serializes this ListActiveEodModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ListActiveEodModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ListActiveEodModelCopyWith<ListActiveEodModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ListActiveEodModelCopyWith<$Res> {
  factory $ListActiveEodModelCopyWith(
          ListActiveEodModel value, $Res Function(ListActiveEodModel) then) =
      _$ListActiveEodModelCopyWithImpl<$Res, ListActiveEodModel>;
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "company_id") int companyId,
      @JsonKey(name: "branch_id") int branchId,
      @JsonKey(name: "cash_box_id") int cashBoxId,
      @JsonKey(name: "cash_box_name") String cashBoxName,
      @JsonKey(name: "opened_by_user_id") int openedByUserId,
      @JsonKey(name: "opened_by_user_name") String openedByUserName,
      @JsonKey(name: "closed_by_user_id") dynamic closedByUserId,
      @JsonKey(name: "closed_by_user_name") dynamic closedByUserName,
      @JsonKey(name: "session_date") DateTime sessionDate,
      @JsonKey(name: "opened_at") DateTime openedAt,
      @JsonKey(name: "closed_at") dynamic closedAt,
      @JsonKey(name: "opened_at_display") String? openedAtDisplay,
      @JsonKey(name: "closed_at_display") dynamic closedAtDisplay,
      @JsonKey(name: "status") String status,
      @JsonKey(name: "status_label") String statusLabel,
      @JsonKey(name: "opening_balance") String openingBalance,
      @JsonKey(name: "calculated_cash_sales") String calculatedCashSales,
      @JsonKey(name: "calculated_card_sales") String calculatedCardSales,
      @JsonKey(name: "calculated_other_payments_total")
      String calculatedOtherPaymentsTotal,
      @JsonKey(name: "calculated_total_sales") String calculatedTotalSales,
      @JsonKey(name: "calculated_cash_refunds") String calculatedCashRefunds,
      @JsonKey(name: "calculated_card_refunds") String calculatedCardRefunds,
      @JsonKey(name: "calculated_total_refunds") String calculatedTotalRefunds,
      @JsonKey(name: "expected_closing_balance") double expectedClosingBalance,
      @JsonKey(name: "actual_closing_balance") dynamic actualClosingBalance,
      @JsonKey(name: "discrepancy_amount") dynamic discrepancyAmount,
      @JsonKey(name: "total_transactions_count") int totalTransactionsCount,
      @JsonKey(name: "notes_opening") dynamic notesOpening,
      @JsonKey(name: "notes_closing") dynamic notesClosing,
      @JsonKey(name: "currency") String currency,
      @JsonKey(name: "currency_label") String currencyLabel,
      @JsonKey(name: "currency_symbol") String currencySymbol,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "sales") dynamic sales,
      @JsonKey(name: "reportDownloadUrl") String? reportDownloadUrl});
}

/// @nodoc
class _$ListActiveEodModelCopyWithImpl<$Res, $Val extends ListActiveEodModel>
    implements $ListActiveEodModelCopyWith<$Res> {
  _$ListActiveEodModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ListActiveEodModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? companyId = null,
    Object? branchId = null,
    Object? cashBoxId = null,
    Object? cashBoxName = null,
    Object? openedByUserId = null,
    Object? openedByUserName = null,
    Object? closedByUserId = freezed,
    Object? closedByUserName = freezed,
    Object? sessionDate = null,
    Object? openedAt = null,
    Object? closedAt = freezed,
    Object? openedAtDisplay = freezed,
    Object? closedAtDisplay = freezed,
    Object? status = null,
    Object? statusLabel = null,
    Object? openingBalance = null,
    Object? calculatedCashSales = null,
    Object? calculatedCardSales = null,
    Object? calculatedOtherPaymentsTotal = null,
    Object? calculatedTotalSales = null,
    Object? calculatedCashRefunds = null,
    Object? calculatedCardRefunds = null,
    Object? calculatedTotalRefunds = null,
    Object? expectedClosingBalance = null,
    Object? actualClosingBalance = freezed,
    Object? discrepancyAmount = freezed,
    Object? totalTransactionsCount = null,
    Object? notesOpening = freezed,
    Object? notesClosing = freezed,
    Object? currency = null,
    Object? currencyLabel = null,
    Object? currencySymbol = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? sales = freezed,
    Object? reportDownloadUrl = freezed,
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
      cashBoxId: null == cashBoxId
          ? _value.cashBoxId
          : cashBoxId // ignore: cast_nullable_to_non_nullable
              as int,
      cashBoxName: null == cashBoxName
          ? _value.cashBoxName
          : cashBoxName // ignore: cast_nullable_to_non_nullable
              as String,
      openedByUserId: null == openedByUserId
          ? _value.openedByUserId
          : openedByUserId // ignore: cast_nullable_to_non_nullable
              as int,
      openedByUserName: null == openedByUserName
          ? _value.openedByUserName
          : openedByUserName // ignore: cast_nullable_to_non_nullable
              as String,
      closedByUserId: freezed == closedByUserId
          ? _value.closedByUserId
          : closedByUserId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      closedByUserName: freezed == closedByUserName
          ? _value.closedByUserName
          : closedByUserName // ignore: cast_nullable_to_non_nullable
              as dynamic,
      sessionDate: null == sessionDate
          ? _value.sessionDate
          : sessionDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      openedAt: null == openedAt
          ? _value.openedAt
          : openedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      closedAt: freezed == closedAt
          ? _value.closedAt
          : closedAt // ignore: cast_nullable_to_non_nullable
              as dynamic,
      openedAtDisplay: freezed == openedAtDisplay
          ? _value.openedAtDisplay
          : openedAtDisplay // ignore: cast_nullable_to_non_nullable
              as String?,
      closedAtDisplay: freezed == closedAtDisplay
          ? _value.closedAtDisplay
          : closedAtDisplay // ignore: cast_nullable_to_non_nullable
              as dynamic,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      statusLabel: null == statusLabel
          ? _value.statusLabel
          : statusLabel // ignore: cast_nullable_to_non_nullable
              as String,
      openingBalance: null == openingBalance
          ? _value.openingBalance
          : openingBalance // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedCashSales: null == calculatedCashSales
          ? _value.calculatedCashSales
          : calculatedCashSales // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedCardSales: null == calculatedCardSales
          ? _value.calculatedCardSales
          : calculatedCardSales // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedOtherPaymentsTotal: null == calculatedOtherPaymentsTotal
          ? _value.calculatedOtherPaymentsTotal
          : calculatedOtherPaymentsTotal // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedTotalSales: null == calculatedTotalSales
          ? _value.calculatedTotalSales
          : calculatedTotalSales // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedCashRefunds: null == calculatedCashRefunds
          ? _value.calculatedCashRefunds
          : calculatedCashRefunds // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedCardRefunds: null == calculatedCardRefunds
          ? _value.calculatedCardRefunds
          : calculatedCardRefunds // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedTotalRefunds: null == calculatedTotalRefunds
          ? _value.calculatedTotalRefunds
          : calculatedTotalRefunds // ignore: cast_nullable_to_non_nullable
              as String,
      expectedClosingBalance: null == expectedClosingBalance
          ? _value.expectedClosingBalance
          : expectedClosingBalance // ignore: cast_nullable_to_non_nullable
              as double,
      actualClosingBalance: freezed == actualClosingBalance
          ? _value.actualClosingBalance
          : actualClosingBalance // ignore: cast_nullable_to_non_nullable
              as dynamic,
      discrepancyAmount: freezed == discrepancyAmount
          ? _value.discrepancyAmount
          : discrepancyAmount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      totalTransactionsCount: null == totalTransactionsCount
          ? _value.totalTransactionsCount
          : totalTransactionsCount // ignore: cast_nullable_to_non_nullable
              as int,
      notesOpening: freezed == notesOpening
          ? _value.notesOpening
          : notesOpening // ignore: cast_nullable_to_non_nullable
              as dynamic,
      notesClosing: freezed == notesClosing
          ? _value.notesClosing
          : notesClosing // ignore: cast_nullable_to_non_nullable
              as dynamic,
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
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sales: freezed == sales
          ? _value.sales
          : sales // ignore: cast_nullable_to_non_nullable
              as dynamic,
      reportDownloadUrl: freezed == reportDownloadUrl
          ? _value.reportDownloadUrl
          : reportDownloadUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ListActiveEodModelImplCopyWith<$Res>
    implements $ListActiveEodModelCopyWith<$Res> {
  factory _$$ListActiveEodModelImplCopyWith(_$ListActiveEodModelImpl value,
          $Res Function(_$ListActiveEodModelImpl) then) =
      __$$ListActiveEodModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: "id") int id,
      @JsonKey(name: "company_id") int companyId,
      @JsonKey(name: "branch_id") int branchId,
      @JsonKey(name: "cash_box_id") int cashBoxId,
      @JsonKey(name: "cash_box_name") String cashBoxName,
      @JsonKey(name: "opened_by_user_id") int openedByUserId,
      @JsonKey(name: "opened_by_user_name") String openedByUserName,
      @JsonKey(name: "closed_by_user_id") dynamic closedByUserId,
      @JsonKey(name: "closed_by_user_name") dynamic closedByUserName,
      @JsonKey(name: "session_date") DateTime sessionDate,
      @JsonKey(name: "opened_at") DateTime openedAt,
      @JsonKey(name: "closed_at") dynamic closedAt,
      @JsonKey(name: "opened_at_display") String? openedAtDisplay,
      @JsonKey(name: "closed_at_display") dynamic closedAtDisplay,
      @JsonKey(name: "status") String status,
      @JsonKey(name: "status_label") String statusLabel,
      @JsonKey(name: "opening_balance") String openingBalance,
      @JsonKey(name: "calculated_cash_sales") String calculatedCashSales,
      @JsonKey(name: "calculated_card_sales") String calculatedCardSales,
      @JsonKey(name: "calculated_other_payments_total")
      String calculatedOtherPaymentsTotal,
      @JsonKey(name: "calculated_total_sales") String calculatedTotalSales,
      @JsonKey(name: "calculated_cash_refunds") String calculatedCashRefunds,
      @JsonKey(name: "calculated_card_refunds") String calculatedCardRefunds,
      @JsonKey(name: "calculated_total_refunds") String calculatedTotalRefunds,
      @JsonKey(name: "expected_closing_balance") double expectedClosingBalance,
      @JsonKey(name: "actual_closing_balance") dynamic actualClosingBalance,
      @JsonKey(name: "discrepancy_amount") dynamic discrepancyAmount,
      @JsonKey(name: "total_transactions_count") int totalTransactionsCount,
      @JsonKey(name: "notes_opening") dynamic notesOpening,
      @JsonKey(name: "notes_closing") dynamic notesClosing,
      @JsonKey(name: "currency") String currency,
      @JsonKey(name: "currency_label") String currencyLabel,
      @JsonKey(name: "currency_symbol") String currencySymbol,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "sales") dynamic sales,
      @JsonKey(name: "reportDownloadUrl") String? reportDownloadUrl});
}

/// @nodoc
class __$$ListActiveEodModelImplCopyWithImpl<$Res>
    extends _$ListActiveEodModelCopyWithImpl<$Res, _$ListActiveEodModelImpl>
    implements _$$ListActiveEodModelImplCopyWith<$Res> {
  __$$ListActiveEodModelImplCopyWithImpl(_$ListActiveEodModelImpl _value,
      $Res Function(_$ListActiveEodModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of ListActiveEodModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? companyId = null,
    Object? branchId = null,
    Object? cashBoxId = null,
    Object? cashBoxName = null,
    Object? openedByUserId = null,
    Object? openedByUserName = null,
    Object? closedByUserId = freezed,
    Object? closedByUserName = freezed,
    Object? sessionDate = null,
    Object? openedAt = null,
    Object? closedAt = freezed,
    Object? openedAtDisplay = freezed,
    Object? closedAtDisplay = freezed,
    Object? status = null,
    Object? statusLabel = null,
    Object? openingBalance = null,
    Object? calculatedCashSales = null,
    Object? calculatedCardSales = null,
    Object? calculatedOtherPaymentsTotal = null,
    Object? calculatedTotalSales = null,
    Object? calculatedCashRefunds = null,
    Object? calculatedCardRefunds = null,
    Object? calculatedTotalRefunds = null,
    Object? expectedClosingBalance = null,
    Object? actualClosingBalance = freezed,
    Object? discrepancyAmount = freezed,
    Object? totalTransactionsCount = null,
    Object? notesOpening = freezed,
    Object? notesClosing = freezed,
    Object? currency = null,
    Object? currencyLabel = null,
    Object? currencySymbol = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? sales = freezed,
    Object? reportDownloadUrl = freezed,
  }) {
    return _then(_$ListActiveEodModelImpl(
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
      cashBoxId: null == cashBoxId
          ? _value.cashBoxId
          : cashBoxId // ignore: cast_nullable_to_non_nullable
              as int,
      cashBoxName: null == cashBoxName
          ? _value.cashBoxName
          : cashBoxName // ignore: cast_nullable_to_non_nullable
              as String,
      openedByUserId: null == openedByUserId
          ? _value.openedByUserId
          : openedByUserId // ignore: cast_nullable_to_non_nullable
              as int,
      openedByUserName: null == openedByUserName
          ? _value.openedByUserName
          : openedByUserName // ignore: cast_nullable_to_non_nullable
              as String,
      closedByUserId: freezed == closedByUserId
          ? _value.closedByUserId
          : closedByUserId // ignore: cast_nullable_to_non_nullable
              as dynamic,
      closedByUserName: freezed == closedByUserName
          ? _value.closedByUserName
          : closedByUserName // ignore: cast_nullable_to_non_nullable
              as dynamic,
      sessionDate: null == sessionDate
          ? _value.sessionDate
          : sessionDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      openedAt: null == openedAt
          ? _value.openedAt
          : openedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      closedAt: freezed == closedAt
          ? _value.closedAt
          : closedAt // ignore: cast_nullable_to_non_nullable
              as dynamic,
      openedAtDisplay: freezed == openedAtDisplay
          ? _value.openedAtDisplay
          : openedAtDisplay // ignore: cast_nullable_to_non_nullable
              as String?,
      closedAtDisplay: freezed == closedAtDisplay
          ? _value.closedAtDisplay
          : closedAtDisplay // ignore: cast_nullable_to_non_nullable
              as dynamic,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      statusLabel: null == statusLabel
          ? _value.statusLabel
          : statusLabel // ignore: cast_nullable_to_non_nullable
              as String,
      openingBalance: null == openingBalance
          ? _value.openingBalance
          : openingBalance // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedCashSales: null == calculatedCashSales
          ? _value.calculatedCashSales
          : calculatedCashSales // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedCardSales: null == calculatedCardSales
          ? _value.calculatedCardSales
          : calculatedCardSales // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedOtherPaymentsTotal: null == calculatedOtherPaymentsTotal
          ? _value.calculatedOtherPaymentsTotal
          : calculatedOtherPaymentsTotal // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedTotalSales: null == calculatedTotalSales
          ? _value.calculatedTotalSales
          : calculatedTotalSales // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedCashRefunds: null == calculatedCashRefunds
          ? _value.calculatedCashRefunds
          : calculatedCashRefunds // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedCardRefunds: null == calculatedCardRefunds
          ? _value.calculatedCardRefunds
          : calculatedCardRefunds // ignore: cast_nullable_to_non_nullable
              as String,
      calculatedTotalRefunds: null == calculatedTotalRefunds
          ? _value.calculatedTotalRefunds
          : calculatedTotalRefunds // ignore: cast_nullable_to_non_nullable
              as String,
      expectedClosingBalance: null == expectedClosingBalance
          ? _value.expectedClosingBalance
          : expectedClosingBalance // ignore: cast_nullable_to_non_nullable
              as double,
      actualClosingBalance: freezed == actualClosingBalance
          ? _value.actualClosingBalance
          : actualClosingBalance // ignore: cast_nullable_to_non_nullable
              as dynamic,
      discrepancyAmount: freezed == discrepancyAmount
          ? _value.discrepancyAmount
          : discrepancyAmount // ignore: cast_nullable_to_non_nullable
              as dynamic,
      totalTransactionsCount: null == totalTransactionsCount
          ? _value.totalTransactionsCount
          : totalTransactionsCount // ignore: cast_nullable_to_non_nullable
              as int,
      notesOpening: freezed == notesOpening
          ? _value.notesOpening
          : notesOpening // ignore: cast_nullable_to_non_nullable
              as dynamic,
      notesClosing: freezed == notesClosing
          ? _value.notesClosing
          : notesClosing // ignore: cast_nullable_to_non_nullable
              as dynamic,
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
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      updatedAt: null == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sales: freezed == sales
          ? _value.sales
          : sales // ignore: cast_nullable_to_non_nullable
              as dynamic,
      reportDownloadUrl: freezed == reportDownloadUrl
          ? _value.reportDownloadUrl
          : reportDownloadUrl // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ListActiveEodModelImpl implements _ListActiveEodModel {
  const _$ListActiveEodModelImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "company_id") required this.companyId,
      @JsonKey(name: "branch_id") required this.branchId,
      @JsonKey(name: "cash_box_id") required this.cashBoxId,
      @JsonKey(name: "cash_box_name") required this.cashBoxName,
      @JsonKey(name: "opened_by_user_id") required this.openedByUserId,
      @JsonKey(name: "opened_by_user_name") required this.openedByUserName,
      @JsonKey(name: "closed_by_user_id") required this.closedByUserId,
      @JsonKey(name: "closed_by_user_name") this.closedByUserName,
      @JsonKey(name: "session_date") required this.sessionDate,
      @JsonKey(name: "opened_at") required this.openedAt,
      @JsonKey(name: "closed_at") required this.closedAt,
      @JsonKey(name: "opened_at_display") this.openedAtDisplay,
      @JsonKey(name: "closed_at_display") this.closedAtDisplay,
      @JsonKey(name: "status") required this.status,
      @JsonKey(name: "status_label") required this.statusLabel,
      @JsonKey(name: "opening_balance") required this.openingBalance,
      @JsonKey(name: "calculated_cash_sales") required this.calculatedCashSales,
      @JsonKey(name: "calculated_card_sales") required this.calculatedCardSales,
      @JsonKey(name: "calculated_other_payments_total")
      required this.calculatedOtherPaymentsTotal,
      @JsonKey(name: "calculated_total_sales")
      required this.calculatedTotalSales,
      @JsonKey(name: "calculated_cash_refunds")
      required this.calculatedCashRefunds,
      @JsonKey(name: "calculated_card_refunds")
      required this.calculatedCardRefunds,
      @JsonKey(name: "calculated_total_refunds")
      required this.calculatedTotalRefunds,
      @JsonKey(name: "expected_closing_balance")
      this.expectedClosingBalance = 0.0,
      @JsonKey(name: "actual_closing_balance")
      required this.actualClosingBalance,
      @JsonKey(name: "discrepancy_amount") required this.discrepancyAmount,
      @JsonKey(name: "total_transactions_count")
      required this.totalTransactionsCount,
      @JsonKey(name: "notes_opening") required this.notesOpening,
      @JsonKey(name: "notes_closing") required this.notesClosing,
      @JsonKey(name: "currency") required this.currency,
      @JsonKey(name: "currency_label") required this.currencyLabel,
      @JsonKey(name: "currency_symbol") required this.currencySymbol,
      @JsonKey(name: "created_at") required this.createdAt,
      @JsonKey(name: "updated_at") required this.updatedAt,
      @JsonKey(name: "sales") this.sales,
      @JsonKey(name: "reportDownloadUrl") this.reportDownloadUrl});

  factory _$ListActiveEodModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ListActiveEodModelImplFromJson(json);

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
  @JsonKey(name: "cash_box_id")
  final int cashBoxId;
  @override
  @JsonKey(name: "cash_box_name")
  final String cashBoxName;
  @override
  @JsonKey(name: "opened_by_user_id")
  final int openedByUserId;
  @override
  @JsonKey(name: "opened_by_user_name")
  final String openedByUserName;
  @override
  @JsonKey(name: "closed_by_user_id")
  final dynamic closedByUserId;
  @override
  @JsonKey(name: "closed_by_user_name")
  final dynamic closedByUserName;
  @override
  @JsonKey(name: "session_date")
  final DateTime sessionDate;
  @override
  @JsonKey(name: "opened_at")
  final DateTime openedAt;
  @override
  @JsonKey(name: "closed_at")
  final dynamic closedAt;
  @override
  @JsonKey(name: "opened_at_display")
  final String? openedAtDisplay;
  @override
  @JsonKey(name: "closed_at_display")
  final dynamic closedAtDisplay;
  @override
  @JsonKey(name: "status")
  final String status;
  @override
  @JsonKey(name: "status_label")
  final String statusLabel;
  @override
  @JsonKey(name: "opening_balance")
  final String openingBalance;
  @override
  @JsonKey(name: "calculated_cash_sales")
  final String calculatedCashSales;
  @override
  @JsonKey(name: "calculated_card_sales")
  final String calculatedCardSales;
  @override
  @JsonKey(name: "calculated_other_payments_total")
  final String calculatedOtherPaymentsTotal;
  @override
  @JsonKey(name: "calculated_total_sales")
  final String calculatedTotalSales;
  @override
  @JsonKey(name: "calculated_cash_refunds")
  final String calculatedCashRefunds;
  @override
  @JsonKey(name: "calculated_card_refunds")
  final String calculatedCardRefunds;
  @override
  @JsonKey(name: "calculated_total_refunds")
  final String calculatedTotalRefunds;
  @override
  @JsonKey(name: "expected_closing_balance")
  final double expectedClosingBalance;
  @override
  @JsonKey(name: "actual_closing_balance")
  final dynamic actualClosingBalance;
  @override
  @JsonKey(name: "discrepancy_amount")
  final dynamic discrepancyAmount;
  @override
  @JsonKey(name: "total_transactions_count")
  final int totalTransactionsCount;
  @override
  @JsonKey(name: "notes_opening")
  final dynamic notesOpening;
  @override
  @JsonKey(name: "notes_closing")
  final dynamic notesClosing;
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
  @JsonKey(name: "created_at")
  final DateTime createdAt;
  @override
  @JsonKey(name: "updated_at")
  final DateTime updatedAt;
  @override
  @JsonKey(name: "sales")
  final dynamic sales;
  @override
  @JsonKey(name: "reportDownloadUrl")
  final String? reportDownloadUrl;

  @override
  String toString() {
    return 'ListActiveEodModel(id: $id, companyId: $companyId, branchId: $branchId, cashBoxId: $cashBoxId, cashBoxName: $cashBoxName, openedByUserId: $openedByUserId, openedByUserName: $openedByUserName, closedByUserId: $closedByUserId, closedByUserName: $closedByUserName, sessionDate: $sessionDate, openedAt: $openedAt, closedAt: $closedAt, openedAtDisplay: $openedAtDisplay, closedAtDisplay: $closedAtDisplay, status: $status, statusLabel: $statusLabel, openingBalance: $openingBalance, calculatedCashSales: $calculatedCashSales, calculatedCardSales: $calculatedCardSales, calculatedOtherPaymentsTotal: $calculatedOtherPaymentsTotal, calculatedTotalSales: $calculatedTotalSales, calculatedCashRefunds: $calculatedCashRefunds, calculatedCardRefunds: $calculatedCardRefunds, calculatedTotalRefunds: $calculatedTotalRefunds, expectedClosingBalance: $expectedClosingBalance, actualClosingBalance: $actualClosingBalance, discrepancyAmount: $discrepancyAmount, totalTransactionsCount: $totalTransactionsCount, notesOpening: $notesOpening, notesClosing: $notesClosing, currency: $currency, currencyLabel: $currencyLabel, currencySymbol: $currencySymbol, createdAt: $createdAt, updatedAt: $updatedAt, sales: $sales, reportDownloadUrl: $reportDownloadUrl)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ListActiveEodModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.companyId, companyId) ||
                other.companyId == companyId) &&
            (identical(other.branchId, branchId) ||
                other.branchId == branchId) &&
            (identical(other.cashBoxId, cashBoxId) ||
                other.cashBoxId == cashBoxId) &&
            (identical(other.cashBoxName, cashBoxName) ||
                other.cashBoxName == cashBoxName) &&
            (identical(other.openedByUserId, openedByUserId) ||
                other.openedByUserId == openedByUserId) &&
            (identical(other.openedByUserName, openedByUserName) ||
                other.openedByUserName == openedByUserName) &&
            const DeepCollectionEquality()
                .equals(other.closedByUserId, closedByUserId) &&
            const DeepCollectionEquality()
                .equals(other.closedByUserName, closedByUserName) &&
            (identical(other.sessionDate, sessionDate) ||
                other.sessionDate == sessionDate) &&
            (identical(other.openedAt, openedAt) ||
                other.openedAt == openedAt) &&
            const DeepCollectionEquality().equals(other.closedAt, closedAt) &&
            (identical(other.openedAtDisplay, openedAtDisplay) ||
                other.openedAtDisplay == openedAtDisplay) &&
            const DeepCollectionEquality()
                .equals(other.closedAtDisplay, closedAtDisplay) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.statusLabel, statusLabel) ||
                other.statusLabel == statusLabel) &&
            (identical(other.openingBalance, openingBalance) ||
                other.openingBalance == openingBalance) &&
            (identical(other.calculatedCashSales, calculatedCashSales) ||
                other.calculatedCashSales == calculatedCashSales) &&
            (identical(other.calculatedCardSales, calculatedCardSales) ||
                other.calculatedCardSales == calculatedCardSales) &&
            (identical(other.calculatedOtherPaymentsTotal,
                    calculatedOtherPaymentsTotal) ||
                other.calculatedOtherPaymentsTotal ==
                    calculatedOtherPaymentsTotal) &&
            (identical(other.calculatedTotalSales, calculatedTotalSales) ||
                other.calculatedTotalSales == calculatedTotalSales) &&
            (identical(other.calculatedCashRefunds, calculatedCashRefunds) ||
                other.calculatedCashRefunds == calculatedCashRefunds) &&
            (identical(other.calculatedCardRefunds, calculatedCardRefunds) ||
                other.calculatedCardRefunds == calculatedCardRefunds) &&
            (identical(other.calculatedTotalRefunds, calculatedTotalRefunds) ||
                other.calculatedTotalRefunds == calculatedTotalRefunds) &&
            (identical(other.expectedClosingBalance, expectedClosingBalance) ||
                other.expectedClosingBalance == expectedClosingBalance) &&
            const DeepCollectionEquality()
                .equals(other.actualClosingBalance, actualClosingBalance) &&
            const DeepCollectionEquality()
                .equals(other.discrepancyAmount, discrepancyAmount) &&
            (identical(other.totalTransactionsCount, totalTransactionsCount) ||
                other.totalTransactionsCount == totalTransactionsCount) &&
            const DeepCollectionEquality()
                .equals(other.notesOpening, notesOpening) &&
            const DeepCollectionEquality()
                .equals(other.notesClosing, notesClosing) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.currencyLabel, currencyLabel) ||
                other.currencyLabel == currencyLabel) &&
            (identical(other.currencySymbol, currencySymbol) ||
                other.currencySymbol == currencySymbol) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            const DeepCollectionEquality().equals(other.sales, sales) &&
            (identical(other.reportDownloadUrl, reportDownloadUrl) ||
                other.reportDownloadUrl == reportDownloadUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        companyId,
        branchId,
        cashBoxId,
        cashBoxName,
        openedByUserId,
        openedByUserName,
        const DeepCollectionEquality().hash(closedByUserId),
        const DeepCollectionEquality().hash(closedByUserName),
        sessionDate,
        openedAt,
        const DeepCollectionEquality().hash(closedAt),
        openedAtDisplay,
        const DeepCollectionEquality().hash(closedAtDisplay),
        status,
        statusLabel,
        openingBalance,
        calculatedCashSales,
        calculatedCardSales,
        calculatedOtherPaymentsTotal,
        calculatedTotalSales,
        calculatedCashRefunds,
        calculatedCardRefunds,
        calculatedTotalRefunds,
        expectedClosingBalance,
        const DeepCollectionEquality().hash(actualClosingBalance),
        const DeepCollectionEquality().hash(discrepancyAmount),
        totalTransactionsCount,
        const DeepCollectionEquality().hash(notesOpening),
        const DeepCollectionEquality().hash(notesClosing),
        currency,
        currencyLabel,
        currencySymbol,
        createdAt,
        updatedAt,
        const DeepCollectionEquality().hash(sales),
        reportDownloadUrl
      ]);

  /// Create a copy of ListActiveEodModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ListActiveEodModelImplCopyWith<_$ListActiveEodModelImpl> get copyWith =>
      __$$ListActiveEodModelImplCopyWithImpl<_$ListActiveEodModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ListActiveEodModelImplToJson(
      this,
    );
  }
}

abstract class _ListActiveEodModel implements ListActiveEodModel {
  const factory _ListActiveEodModel(
      {@JsonKey(name: "id") required final int id,
      @JsonKey(name: "company_id") required final int companyId,
      @JsonKey(name: "branch_id") required final int branchId,
      @JsonKey(name: "cash_box_id") required final int cashBoxId,
      @JsonKey(name: "cash_box_name") required final String cashBoxName,
      @JsonKey(name: "opened_by_user_id") required final int openedByUserId,
      @JsonKey(name: "opened_by_user_name")
      required final String openedByUserName,
      @JsonKey(name: "closed_by_user_id") required final dynamic closedByUserId,
      @JsonKey(name: "closed_by_user_name") final dynamic closedByUserName,
      @JsonKey(name: "session_date") required final DateTime sessionDate,
      @JsonKey(name: "opened_at") required final DateTime openedAt,
      @JsonKey(name: "closed_at") required final dynamic closedAt,
      @JsonKey(name: "opened_at_display") final String? openedAtDisplay,
      @JsonKey(name: "closed_at_display") final dynamic closedAtDisplay,
      @JsonKey(name: "status") required final String status,
      @JsonKey(name: "status_label") required final String statusLabel,
      @JsonKey(name: "opening_balance") required final String openingBalance,
      @JsonKey(name: "calculated_cash_sales")
      required final String calculatedCashSales,
      @JsonKey(name: "calculated_card_sales")
      required final String calculatedCardSales,
      @JsonKey(name: "calculated_other_payments_total")
      required final String calculatedOtherPaymentsTotal,
      @JsonKey(name: "calculated_total_sales")
      required final String calculatedTotalSales,
      @JsonKey(name: "calculated_cash_refunds")
      required final String calculatedCashRefunds,
      @JsonKey(name: "calculated_card_refunds")
      required final String calculatedCardRefunds,
      @JsonKey(name: "calculated_total_refunds")
      required final String calculatedTotalRefunds,
      @JsonKey(name: "expected_closing_balance")
      final double expectedClosingBalance,
      @JsonKey(name: "actual_closing_balance")
      required final dynamic actualClosingBalance,
      @JsonKey(name: "discrepancy_amount")
      required final dynamic discrepancyAmount,
      @JsonKey(name: "total_transactions_count")
      required final int totalTransactionsCount,
      @JsonKey(name: "notes_opening") required final dynamic notesOpening,
      @JsonKey(name: "notes_closing") required final dynamic notesClosing,
      @JsonKey(name: "currency") required final String currency,
      @JsonKey(name: "currency_label") required final String currencyLabel,
      @JsonKey(name: "currency_symbol") required final String currencySymbol,
      @JsonKey(name: "created_at") required final DateTime createdAt,
      @JsonKey(name: "updated_at") required final DateTime updatedAt,
      @JsonKey(name: "sales") final dynamic sales,
      @JsonKey(name: "reportDownloadUrl")
      final String? reportDownloadUrl}) = _$ListActiveEodModelImpl;

  factory _ListActiveEodModel.fromJson(Map<String, dynamic> json) =
      _$ListActiveEodModelImpl.fromJson;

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
  @JsonKey(name: "cash_box_id")
  int get cashBoxId;
  @override
  @JsonKey(name: "cash_box_name")
  String get cashBoxName;
  @override
  @JsonKey(name: "opened_by_user_id")
  int get openedByUserId;
  @override
  @JsonKey(name: "opened_by_user_name")
  String get openedByUserName;
  @override
  @JsonKey(name: "closed_by_user_id")
  dynamic get closedByUserId;
  @override
  @JsonKey(name: "closed_by_user_name")
  dynamic get closedByUserName;
  @override
  @JsonKey(name: "session_date")
  DateTime get sessionDate;
  @override
  @JsonKey(name: "opened_at")
  DateTime get openedAt;
  @override
  @JsonKey(name: "closed_at")
  dynamic get closedAt;
  @override
  @JsonKey(name: "opened_at_display")
  String? get openedAtDisplay;
  @override
  @JsonKey(name: "closed_at_display")
  dynamic get closedAtDisplay;
  @override
  @JsonKey(name: "status")
  String get status;
  @override
  @JsonKey(name: "status_label")
  String get statusLabel;
  @override
  @JsonKey(name: "opening_balance")
  String get openingBalance;
  @override
  @JsonKey(name: "calculated_cash_sales")
  String get calculatedCashSales;
  @override
  @JsonKey(name: "calculated_card_sales")
  String get calculatedCardSales;
  @override
  @JsonKey(name: "calculated_other_payments_total")
  String get calculatedOtherPaymentsTotal;
  @override
  @JsonKey(name: "calculated_total_sales")
  String get calculatedTotalSales;
  @override
  @JsonKey(name: "calculated_cash_refunds")
  String get calculatedCashRefunds;
  @override
  @JsonKey(name: "calculated_card_refunds")
  String get calculatedCardRefunds;
  @override
  @JsonKey(name: "calculated_total_refunds")
  String get calculatedTotalRefunds;
  @override
  @JsonKey(name: "expected_closing_balance")
  double get expectedClosingBalance;
  @override
  @JsonKey(name: "actual_closing_balance")
  dynamic get actualClosingBalance;
  @override
  @JsonKey(name: "discrepancy_amount")
  dynamic get discrepancyAmount;
  @override
  @JsonKey(name: "total_transactions_count")
  int get totalTransactionsCount;
  @override
  @JsonKey(name: "notes_opening")
  dynamic get notesOpening;
  @override
  @JsonKey(name: "notes_closing")
  dynamic get notesClosing;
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
  @JsonKey(name: "created_at")
  DateTime get createdAt;
  @override
  @JsonKey(name: "updated_at")
  DateTime get updatedAt;
  @override
  @JsonKey(name: "sales")
  dynamic get sales;
  @override
  @JsonKey(name: "reportDownloadUrl")
  String? get reportDownloadUrl;

  /// Create a copy of ListActiveEodModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ListActiveEodModelImplCopyWith<_$ListActiveEodModelImpl> get copyWith =>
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
  @JsonKey(name: "phone_number")
  String? get phoneNumber => throw _privateConstructorUsedError;
  @JsonKey(name: "avatar_url")
  String? get avatarUrl => throw _privateConstructorUsedError;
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
      @JsonKey(name: "phone_number") String? phoneNumber,
      @JsonKey(name: "avatar_url") String? avatarUrl,
      @JsonKey(name: "email_verified_at") dynamic emailVerifiedAt,
      @JsonKey(name: "roles") List<String> roles,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "company") Company company});

  $CompanyCopyWith<$Res> get company;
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
    Object? phoneNumber = freezed,
    Object? avatarUrl = freezed,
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
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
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

  /// Create a copy of User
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
      @JsonKey(name: "phone_number") String? phoneNumber,
      @JsonKey(name: "avatar_url") String? avatarUrl,
      @JsonKey(name: "email_verified_at") dynamic emailVerifiedAt,
      @JsonKey(name: "roles") List<String> roles,
      @JsonKey(name: "created_at") DateTime createdAt,
      @JsonKey(name: "updated_at") DateTime updatedAt,
      @JsonKey(name: "company") Company company});

  @override
  $CompanyCopyWith<$Res> get company;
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
    Object? phoneNumber = freezed,
    Object? avatarUrl = freezed,
    Object? emailVerifiedAt = freezed,
    Object? roles = null,
    Object? createdAt = null,
    Object? updatedAt = null,
    Object? company = null,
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
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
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
class _$UserImpl implements _User {
  const _$UserImpl(
      {@JsonKey(name: "id") required this.id,
      @JsonKey(name: "name") required this.name,
      @JsonKey(name: "email") required this.email,
      @JsonKey(name: "phone_number") this.phoneNumber,
      @JsonKey(name: "avatar_url") this.avatarUrl,
      @JsonKey(name: "email_verified_at") this.emailVerifiedAt,
      @JsonKey(name: "roles") required final List<String> roles,
      @JsonKey(name: "created_at") required this.createdAt,
      @JsonKey(name: "updated_at") required this.updatedAt,
      @JsonKey(name: "company") required this.company})
      : _roles = roles;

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
  @JsonKey(name: "phone_number")
  final String? phoneNumber;
  @override
  @JsonKey(name: "avatar_url")
  final String? avatarUrl;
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
    return 'User(id: $id, name: $name, email: $email, phoneNumber: $phoneNumber, avatarUrl: $avatarUrl, emailVerifiedAt: $emailVerifiedAt, roles: $roles, createdAt: $createdAt, updatedAt: $updatedAt, company: $company)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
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
      @JsonKey(name: "phone_number") final String? phoneNumber,
      @JsonKey(name: "avatar_url") final String? avatarUrl,
      @JsonKey(name: "email_verified_at") final dynamic emailVerifiedAt,
      @JsonKey(name: "roles") required final List<String> roles,
      @JsonKey(name: "created_at") required final DateTime createdAt,
      @JsonKey(name: "updated_at") required final DateTime updatedAt,
      @JsonKey(name: "company") required final Company company}) = _$UserImpl;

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
  @JsonKey(name: "phone_number")
  String? get phoneNumber;
  @override
  @JsonKey(name: "avatar_url")
  String? get avatarUrl;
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

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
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
  String? get phone => throw _privateConstructorUsedError;
  @JsonKey(name: "email")
  String? get email => throw _privateConstructorUsedError;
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
      @JsonKey(name: "phone") String? phone,
      @JsonKey(name: "email") String? email,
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
    Object? phone = freezed,
    Object? email = freezed,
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
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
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
      @JsonKey(name: "phone") String? phone,
      @JsonKey(name: "email") String? email,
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
    Object? phone = freezed,
    Object? email = freezed,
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
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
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
      @JsonKey(name: "phone") this.phone,
      @JsonKey(name: "email") this.email,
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
  final String? phone;
  @override
  @JsonKey(name: "email")
  final String? email;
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
          @JsonKey(name: "phone") final String? phone,
          @JsonKey(name: "email") final String? email,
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
  String? get phone;
  @override
  @JsonKey(name: "email")
  String? get email;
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
