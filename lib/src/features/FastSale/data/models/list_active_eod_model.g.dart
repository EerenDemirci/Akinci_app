// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_active_eod_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ListActiveEodModelImpl _$$ListActiveEodModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ListActiveEodModelImpl(
      id: (json['id'] as num).toInt(),
      companyId: (json['company_id'] as num).toInt(),
      branchId: (json['branch_id'] as num).toInt(),
      cashBoxId: (json['cash_box_id'] as num).toInt(),
      cashBoxName: json['cash_box_name'] as String,
      openedByUserId: (json['opened_by_user_id'] as num).toInt(),
      openedByUserName: json['opened_by_user_name'] as String,
      closedByUserId: json['closed_by_user_id'],
      closedByUserName: json['closed_by_user_name'],
      sessionDate: DateTime.parse(json['session_date'] as String),
      openedAt: DateTime.parse(json['opened_at'] as String),
      closedAt: json['closed_at'],
      openedAtDisplay: json['opened_at_display'] as String?,
      closedAtDisplay: json['closed_at_display'],
      status: json['status'] as String,
      statusLabel: json['status_label'] as String,
      openingBalance: json['opening_balance'] as String,
      calculatedCashSales: json['calculated_cash_sales'] as String,
      calculatedCardSales: json['calculated_card_sales'] as String,
      calculatedOtherPaymentsTotal:
          json['calculated_other_payments_total'] as String,
      calculatedTotalSales: json['calculated_total_sales'] as String,
      calculatedCashRefunds: json['calculated_cash_refunds'] as String,
      calculatedCardRefunds: json['calculated_card_refunds'] as String,
      calculatedTotalRefunds: json['calculated_total_refunds'] as String,
      expectedClosingBalance:
          (json['expected_closing_balance'] as num?)?.toDouble() ?? 0.0,
      actualClosingBalance: json['actual_closing_balance'],
      discrepancyAmount: json['discrepancy_amount'],
      totalTransactionsCount: (json['total_transactions_count'] as num).toInt(),
      notesOpening: json['notes_opening'],
      notesClosing: json['notes_closing'],
      currency: json['currency'] as String,
      currencyLabel: json['currency_label'] as String,
      currencySymbol: json['currency_symbol'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      sales: json['sales'],
      reportDownloadUrl: json['reportDownloadUrl'] as String?,
    );

Map<String, dynamic> _$$ListActiveEodModelImplToJson(
        _$ListActiveEodModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'company_id': instance.companyId,
      'branch_id': instance.branchId,
      'cash_box_id': instance.cashBoxId,
      'cash_box_name': instance.cashBoxName,
      'opened_by_user_id': instance.openedByUserId,
      'opened_by_user_name': instance.openedByUserName,
      'closed_by_user_id': instance.closedByUserId,
      'closed_by_user_name': instance.closedByUserName,
      'session_date': instance.sessionDate.toIso8601String(),
      'opened_at': instance.openedAt.toIso8601String(),
      'closed_at': instance.closedAt,
      'opened_at_display': instance.openedAtDisplay,
      'closed_at_display': instance.closedAtDisplay,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'opening_balance': instance.openingBalance,
      'calculated_cash_sales': instance.calculatedCashSales,
      'calculated_card_sales': instance.calculatedCardSales,
      'calculated_other_payments_total': instance.calculatedOtherPaymentsTotal,
      'calculated_total_sales': instance.calculatedTotalSales,
      'calculated_cash_refunds': instance.calculatedCashRefunds,
      'calculated_card_refunds': instance.calculatedCardRefunds,
      'calculated_total_refunds': instance.calculatedTotalRefunds,
      'expected_closing_balance': instance.expectedClosingBalance,
      'actual_closing_balance': instance.actualClosingBalance,
      'discrepancy_amount': instance.discrepancyAmount,
      'total_transactions_count': instance.totalTransactionsCount,
      'notes_opening': instance.notesOpening,
      'notes_closing': instance.notesClosing,
      'currency': instance.currency,
      'currency_label': instance.currencyLabel,
      'currency_symbol': instance.currencySymbol,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'sales': instance.sales,
      'reportDownloadUrl': instance.reportDownloadUrl,
    };

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      email: json['email'] as String,
      phoneNumber: json['phone_number'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      emailVerifiedAt: json['email_verified_at'],
      roles: (json['roles'] as List<dynamic>).map((e) => e as String).toList(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      company: Company.fromJson(json['company'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'phone_number': instance.phoneNumber,
      'avatar_url': instance.avatarUrl,
      'email_verified_at': instance.emailVerifiedAt,
      'roles': instance.roles,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'company': instance.company,
    };

_$CompanyImpl _$$CompanyImplFromJson(Map<String, dynamic> json) =>
    _$CompanyImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      tradeName: json['trade_name'],
      taxNumber: json['tax_number'],
      taxOffice: json['tax_office'],
      phone: json['phone'] as String?,
      email: json['email'] as String?,
      address: json['address'],
      isActive: json['is_active'],
    );

Map<String, dynamic> _$$CompanyImplToJson(_$CompanyImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'trade_name': instance.tradeName,
      'tax_number': instance.taxNumber,
      'tax_office': instance.taxOffice,
      'phone': instance.phone,
      'email': instance.email,
      'address': instance.address,
      'is_active': instance.isActive,
    };
