// To parse this JSON data, do
//
//     final closeEodSessionModel = closeEodSessionModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'close_eod_session_model.freezed.dart';
part 'close_eod_session_model.g.dart';

CloseEodSessionModel closeEodSessionModelFromJson(String str) => CloseEodSessionModel.fromJson(json.decode(str));

String closeEodSessionModelToJson(CloseEodSessionModel data) => json.encode(data.toJson());



@freezed
class CloseEodSessionModel with _$CloseEodSessionModel {
    const factory CloseEodSessionModel({
        @JsonKey(name: "id")
        required int id,
        @JsonKey(name: "company_id")
        required int companyId,
        @JsonKey(name: "branch_id")
        required int branchId,
        @JsonKey(name: "cash_box_id")
        required int cashBoxId,
        @JsonKey(name: "cash_box_name")
        required String cashBoxName,
        @JsonKey(name: "opened_by_user_id")
        required int openedByUserId,
        @JsonKey(name: "opened_by_user_name")
        required String openedByUserName,
        @JsonKey(name: "closed_by_user_id")
        required dynamic closedByUserId,
        @JsonKey(name: "closed_by_user_name")
        required dynamic closedByUserName,
        @JsonKey(name: "session_date")
        required String sessionDate,
        @JsonKey(name: "opened_at")
        required String openedAt,
        @JsonKey(name: "closed_at")
        required dynamic closedAt,
        @JsonKey(name: "status")
        required String status,
        @JsonKey(name: "status_label")
        required String statusLabel,
        @JsonKey(name: "opening_balance")
        required String openingBalance,
        @JsonKey(name: "calculated_cash_sales")
        required String calculatedCashSales,
        @JsonKey(name: "calculated_card_sales")
        required String calculatedCardSales,
        @JsonKey(name: "calculated_other_payments_total")
        required String calculatedOtherPaymentsTotal,
        @JsonKey(name: "calculated_total_sales")
        required String calculatedTotalSales,
        @JsonKey(name: "calculated_cash_refunds")
        required String calculatedCashRefunds,
        @JsonKey(name: "calculated_card_refunds")
        required String calculatedCardRefunds,
        @JsonKey(name: "calculated_total_refunds")
        required String calculatedTotalRefunds,
        @JsonKey(name: "expected_closing_balance")
        required dynamic expectedClosingBalance,
        @JsonKey(name: "actual_closing_balance")
        required String actualClosingBalance,
        @JsonKey(name: "discrepancy_amount")
        required String discrepancyAmount,
        @JsonKey(name: "total_transactions_count")
        required int totalTransactionsCount,
        @JsonKey(name: "notes_opening")
        required dynamic notesOpening,
        @JsonKey(name: "notes_closing")
        required dynamic notesClosing,
        @JsonKey(name: "currency")
        required String currency,
        @JsonKey(name: "currency_label")
        required String currencyLabel,
        @JsonKey(name: "currency_symbol")
        required String currencySymbol,
        @JsonKey(name: "created_at")
        required String createdAt,
        @JsonKey(name: "updated_at")
        required String updatedAt,
        @JsonKey(name: "reportDownloadUrl")
        required String reportDownloadUrl,
    }) = _CloseEodSessionModel;

    factory CloseEodSessionModel.fromJson(Map<String, dynamic> json) => _$CloseEodSessionModelFromJson(json);
}

@freezed
class User with _$User {
    const factory User({
        @JsonKey(name: "id")
        required int id,
        @JsonKey(name: "name")
        required String name,
        @JsonKey(name: "email")
        required String email,
        @JsonKey(name: "phone_number")
        required String phoneNumber,
        @JsonKey(name: "avatar_url")
        required String avatarUrl,
        @JsonKey(name: "email_verified_at")
        required dynamic emailVerifiedAt,
        @JsonKey(name: "roles")
        required List<String> roles,
        @JsonKey(name: "created_at")
        required DateTime createdAt,
        @JsonKey(name: "updated_at")
        required DateTime updatedAt,
        @JsonKey(name: "company")
        required Company company,
    }) = _User;

    factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

@freezed
class Company with _$Company {
    const factory Company({
        @JsonKey(name: "id")
        required int id,
        @JsonKey(name: "name")
        required String name,
        @JsonKey(name: "trade_name")
        required dynamic tradeName,
        @JsonKey(name: "tax_number")
        required dynamic taxNumber,
        @JsonKey(name: "tax_office")
        required dynamic taxOffice,
        @JsonKey(name: "phone")
        required String phone,
        @JsonKey(name: "email")
        required String email,
        @JsonKey(name: "address")
        required dynamic address,
        @JsonKey(name: "is_active")
        required dynamic isActive,
    }) = _Company;

    factory Company.fromJson(Map<String, dynamic> json) => _$CompanyFromJson(json);
}
