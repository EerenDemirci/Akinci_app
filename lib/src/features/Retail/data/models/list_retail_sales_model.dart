// To parse this JSON data, do
//
//     final listRetailSalesModel = listRetailSalesModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'list_retail_sales_model.freezed.dart';
part 'list_retail_sales_model.g.dart';

ListRetailSalesModel listRetailSalesModelFromJson(String str) => ListRetailSalesModel.fromJson(json.decode(str));

String listRetailSalesModelToJson(ListRetailSalesModel data) => json.encode(data.toJson());

@freezed
class ListRetailSalesModel with _$ListRetailSalesModel {
  const factory ListRetailSalesModel({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "company_id") required int companyId,
    @JsonKey(name: "branch_id") required int branchId,
    @JsonKey(name: "user_id") required int userId,
    @JsonKey(name: "customer_id") required int customerId,
    @JsonKey(name: "sale_number") required String saleNumber,
    @JsonKey(name: "sale_date") required DateTime saleDate,
    @JsonKey(name: "subtotal_amount") required String subtotalAmount,
    @JsonKey(name: "discount_amount") required String discountAmount,
    @JsonKey(name: "tax_amount") required String taxAmount,
    @JsonKey(name: "total_amount") required String totalAmount,
    @JsonKey(name: "currency") required String currency,
    @JsonKey(name: "payment_status") required String paymentStatus,
    @JsonKey(name: "status") required String status,
    @JsonKey(name: "pending_order_slot") int? pendingOrderSlot,
    @JsonKey(name: "notes") required dynamic notes,
    @JsonKey(name: "invoice_id") required dynamic invoiceId,
    @JsonKey(name: "eod_session_id") int? eodSessionId,
    @JsonKey(name: "created_at") required DateTime createdAt,
    @JsonKey(name: "updated_at") required DateTime updatedAt,
    @JsonKey(name: "deleted_at") required dynamic deletedAt,
    @JsonKey(name: "customer") required Customer customer,
    @JsonKey(name: "user") required User user,
  }) = _ListRetailSalesModel;

  factory ListRetailSalesModel.fromJson(Map<String, dynamic> json) => _$ListRetailSalesModelFromJson(json);
}

@freezed
class Customer with _$Customer {
  const factory Customer({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "company_id") required int companyId,
    @JsonKey(name: "branch_id") required int branchId,
    @JsonKey(name: "type") required String type,
    @JsonKey(name: "customer_legal_type") required String customerLegalType,
    @JsonKey(name: "trade_name") required dynamic tradeName,
    @JsonKey(name: "first_name") String? firstName,
    @JsonKey(name: "last_name") String? lastName,
    @JsonKey(name: "identity_number") required dynamic identityNumber,
    @JsonKey(name: "tax_number") required dynamic taxNumber,
    @JsonKey(name: "tax_office") required dynamic taxOffice,
    @JsonKey(name: "currency_preference_for_calculations") required String currencyPreferenceForCalculations,
    @JsonKey(name: "email") required dynamic email,
    @JsonKey(name: "is_e_invoice_user") required dynamic isEInvoiceUser,
    @JsonKey(name: "alias") required dynamic alias,
    @JsonKey(name: "phone") required dynamic phone,
    @JsonKey(name: "fax") required dynamic fax,
    @JsonKey(name: "address") required dynamic address,
    @JsonKey(name: "city") required dynamic city,
    @JsonKey(name: "district") required dynamic district,
    @JsonKey(name: "country") required String country,
    @JsonKey(name: "postal_code") required dynamic postalCode,
    @JsonKey(name: "bank_accounts") required dynamic bankAccounts,
    @JsonKey(name: "authorized_persons") required dynamic authorizedPersons,
    @JsonKey(name: "salesman_id") required dynamic salesmanId,
    @JsonKey(name: "is_active") required bool isActive,
    @JsonKey(name: "is_default_retail_customer") required bool isDefaultRetailCustomer,
    @JsonKey(name: "created_at") required DateTime createdAt,
    @JsonKey(name: "updated_at") required DateTime updatedAt,
    @JsonKey(name: "deleted_at") required dynamic deletedAt,
    @JsonKey(name: "full_name") required String fullName,
    @JsonKey(name: "tax_or_identity_number") required dynamic taxOrIdentityNumber,
    @JsonKey(name: "gib_alias") required dynamic gibAlias,
  }) = _Customer;

  factory Customer.fromJson(Map<String, dynamic> json) => _$CustomerFromJson(json);
}

@freezed
class User with _$User {
  const factory User({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "email") required String email,
    @JsonKey(name: "email_verified_at") required dynamic emailVerifiedAt,
    @JsonKey(name: "phone_number") required dynamic phoneNumber,
    @JsonKey(name: "technical_support_access") required int technicalSupportAccess,
    @JsonKey(name: "avatar_path") required dynamic avatarPath,
    @JsonKey(name: "company_id") required dynamic companyId,
    @JsonKey(name: "paytr_user_token") required dynamic paytrUserToken,
    @JsonKey(name: "created_at") required DateTime createdAt,
    @JsonKey(name: "updated_at") required DateTime updatedAt,
    @JsonKey(name: "avatar_url") required String avatarUrl,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

@freezed
class Meta with _$Meta {
  const factory Meta({
    @JsonKey(name: "searchableColumns") required List<String> searchableColumns,
    @JsonKey(name: "sortableColumns") required List<String> sortableColumns,
    @JsonKey(name: "filters") required List<dynamic> filters,
    @JsonKey(name: "availableFilters") required List<AvailableFilter> availableFilters,
    @JsonKey(name: "exportables") required List<dynamic> exportables,
    @JsonKey(name: "aggregations") required dynamic aggregations,
    @JsonKey(name: "scoutEnabled") required bool scoutEnabled,
    @JsonKey(name: "current_page") required int currentPage,
    @JsonKey(name: "last_page") required int lastPage,
    @JsonKey(name: "total") required int total,
    @JsonKey(name: "per_page") required int perPage,
    @JsonKey(name: "from") int? from,
    @JsonKey(name: "to") int? to,
    @JsonKey(name: "total_pages") required int totalPages,
    @JsonKey(name: "per_page_options") required List<int> perPageOptions,
    @JsonKey(name: "prefix") required String prefix,
    @JsonKey(name: "debounceDelay") required int debounceDelay,
  }) = _Meta;

  factory Meta.fromJson(Map<String, dynamic> json) => _$MetaFromJson(json);
}

@freezed
class AvailableFilter with _$AvailableFilter {
  const factory AvailableFilter({
    @JsonKey(name: "type") required String type,
    @JsonKey(name: "column") required String column,
    @JsonKey(name: "label") required String label,
    @JsonKey(name: "options") required List<Option> options,
    @JsonKey(name: "default") required dynamic availableFilterDefault,
    @JsonKey(name: "multiple") required bool multiple,
    @JsonKey(name: "placeholder") required String placeholder,
    @JsonKey(name: "selectedValue") required dynamic selectedValue,
  }) = _AvailableFilter;

  factory AvailableFilter.fromJson(Map<String, dynamic> json) => _$AvailableFilterFromJson(json);
}

@freezed
class Option with _$Option {
  const factory Option({
    @JsonKey(name: "value") required String value,
    @JsonKey(name: "label") required String label,
  }) = _Option;

  factory Option.fromJson(Map<String, dynamic> json) => _$OptionFromJson(json);
}
