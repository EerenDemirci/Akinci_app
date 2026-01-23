// To parse this JSON data, do
//
//     final retailSalesDetailModel = retailSalesDetailModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';
import 'dart:convert';

part 'retail_sales_detail_model.freezed.dart';
part 'retail_sales_detail_model.g.dart';

RetailSalesDetailModel retailSalesDetailModelFromJson(String str) => RetailSalesDetailModel.fromJson(json.decode(str));

String retailSalesDetailModelToJson(RetailSalesDetailModel data) => json.encode(data.toJson());

@freezed
class RetailSalesDetailModel with _$RetailSalesDetailModel {
  const factory RetailSalesDetailModel({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "company_id") required int companyId,
    @JsonKey(name: "branch_id") required int branchId,
    @JsonKey(name: "user_id") required int userId,
    @JsonKey(name: "user") required DataUser user,
    @JsonKey(name: "customer_id") required int customerId,
    @JsonKey(name: "customer") required Customer customer,
    @JsonKey(name: "sale_number") required String saleNumber,
    @JsonKey(name: "sale_date") required DateTime saleDate,
    @JsonKey(name: "formatted_sale_date") required String formattedSaleDate,
    @JsonKey(name: "subtotal_amount") @Default(0) num subtotalAmount,
    @JsonKey(name: "total_discount_exclusive") @Default(0) num totalDiscountExclusive,
    @JsonKey(name: "total_discount_inclusive") @Default(0) num totalDiscountInclusive,
    @JsonKey(name: "tax_amount") @Default(0) num taxAmount,
    @JsonKey(name: "total_amount") @Default(0) num totalAmount,
    @JsonKey(name: "currency") required String currency,
    @JsonKey(name: "currency_label") required String currencyLabel,
    @JsonKey(name: "currency_symbol") required String currencySymbol,
    @JsonKey(name: "payment_status") required String paymentStatus,
    @JsonKey(name: "payment_status_label") required String paymentStatusLabel,
    @JsonKey(name: "status") required String status,
    @JsonKey(name: "status_label") required String statusLabel,
    @JsonKey(name: "notes") dynamic notes,
    @JsonKey(name: "invoice_id") dynamic invoiceId,
    @JsonKey(name: "items") required List<Item> items,
    @JsonKey(name: "financial_transactions") required List<FinancialTransaction> financialTransactions,
    @JsonKey(name: "created_at") required DateTime createdAt,
    @JsonKey(name: "updated_at") required DateTime updatedAt,
  }) = _RetailSalesDetailModel;

  factory RetailSalesDetailModel.fromJson(Map<String, dynamic> json) => _$RetailSalesDetailModelFromJson(json);
}

@freezed
class Customer with _$Customer {
  const factory Customer({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") String? name,
    @JsonKey(name: "trade_name") required dynamic tradeName,
    @JsonKey(name: "first_name") String? firstName,
    @JsonKey(name: "last_name") String? lastName,
    @JsonKey(name: "phone") required dynamic phone,
    @JsonKey(name: "type") required String type,
    @JsonKey(name: "type_label") required String typeLabel,
    @JsonKey(name: "is_default_retail_customer") required bool isDefaultRetailCustomer,
    @JsonKey(name: "full_name") required String fullName,
    @JsonKey(name: "tax_or_identity_number") required dynamic taxOrIdentityNumber,
    @JsonKey(name: "email") required dynamic email,
    @JsonKey(name: "address") dynamic address,
  }) = _Customer;

  factory Customer.fromJson(Map<String, dynamic> json) => _$CustomerFromJson(json);
}

@freezed
class FinancialTransaction with _$FinancialTransaction {
  const factory FinancialTransaction({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "company_id") required int companyId,
    @JsonKey(name: "branch_id") required int branchId,
    @JsonKey(name: "customer_id") required int customerId,
    @JsonKey(name: "cash_box_id") int? cashBoxId,
    @JsonKey(name: "referenceable_id") int? referenceableId,
    @JsonKey(name: "referenceable_type") String? referenceableType,
    @JsonKey(name: "referenceable_type_label") String? referenceableTypeLabel,
    @JsonKey(name: "transaction_type") required String transactionType,
    @JsonKey(name: "transaction_type_label") required String transactionTypeLabel,
    @JsonKey(name: "transaction_type_color") String? transactionTypeColor,
    @JsonKey(name: "payment_method_type") required String paymentMethodType,
    @JsonKey(name: "payment_method_type_label") required String paymentMethodTypeLabel,
    @JsonKey(name: "payment_detailable_id") dynamic paymentDetailableId,
    @JsonKey(name: "payment_detailable_type") dynamic paymentDetailableType,
    @JsonKey(name: "amount") @Default(0) num amount,
    @JsonKey(name: "formatted_amount") required String formattedAmount,
    @JsonKey(name: "currency") required String currency,
    @JsonKey(name: "currency_label") required String currencyLabel,
    @JsonKey(name: "currency_symbol") required String currencySymbol,
    @JsonKey(name: "exchange_rate") @Default(1) num exchangeRate,
    @JsonKey(name: "transaction_date") required DateTime transactionDate,
    @JsonKey(name: "formatted_transaction_date") required String formattedTransactionDate,
    @JsonKey(name: "due_date") dynamic dueDate,
    @JsonKey(name: "formatted_due_date") dynamic formattedDueDate,
    @JsonKey(name: "description") String? description,
    @JsonKey(name: "reference_document_no") dynamic referenceDocumentNo,
    @JsonKey(name: "status") required String status,
    @JsonKey(name: "status_label") required String statusLabel,
    @JsonKey(name: "created_by_user_id") required int createdByUserId,
    @JsonKey(name: "approved_by_user_id") dynamic approvedByUserId,
    @JsonKey(name: "approval_date") dynamic approvalDate,
    @JsonKey(name: "formatted_approval_date") dynamic formattedApprovalDate,
    @JsonKey(name: "created_at") required DateTime createdAt,
    @JsonKey(name: "formatted_created_at") required String formattedCreatedAt,
    @JsonKey(name: "updated_at") required DateTime updatedAt,
    @JsonKey(name: "formatted_updated_at") required String formattedUpdatedAt,
  }) = _FinancialTransaction;

  factory FinancialTransaction.fromJson(Map<String, dynamic> json) => _$FinancialTransactionFromJson(json);
}

@freezed
class Item with _$Item {
  const factory Item({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "sale_id") required int saleId,
    @JsonKey(name: "product_id") required int productId,
    @JsonKey(name: "product") required Product product,
    @JsonKey(name: "product_variation_id") dynamic productVariationId,
    @JsonKey(name: "product_variation") dynamic productVariation,
    @JsonKey(name: "product_name") required String productName,
    @JsonKey(name: "variation_name") dynamic variationName,
    @JsonKey(name: "quantity") @Default(0) num quantity,
    @JsonKey(name: "unit_price") @Default(0) num unitPrice,
    @JsonKey(name: "subtotal") @Default(0) num subtotal,
    @JsonKey(name: "discount_per_unit") @Default(0) num discountPerUnit,
    @JsonKey(name: "discount_type") required String discountType,
    @JsonKey(name: "total_discount") @Default(0) num totalDiscount,
    @JsonKey(name: "discount_amount_exclusive") @Default(0) num discountAmountExclusive,
    @JsonKey(name: "taxable_amount") @Default(0) num taxableAmount,
    @JsonKey(name: "tax_rate") @Default(0) num taxRate,
    @JsonKey(name: "tax_amount") @Default(0) num taxAmount,
    @JsonKey(name: "total_item_price") @Default(0) num totalItemPrice,
  }) = _Item;

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
}

@freezed
class Product with _$Product {
  const factory Product({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "sku") String? sku,
    @JsonKey(name: "barcode") String? barcode,
    @JsonKey(name: "is_weighted") required bool isWeighted,
    @JsonKey(name: "retail_selling_price") @Default(0) num retailSellingPrice,
    @JsonKey(name: "retail_tax_rate") required String retailTaxRate,
    @JsonKey(name: "retail_tax_rate_value") @Default(0) num retailTaxRateValue,
    @JsonKey(name: "retail_tax_rate_label") required String retailTaxRateLabel,
    @JsonKey(name: "retail_currency") required String retailCurrency,
    @JsonKey(name: "retail_currency_label") required String retailCurrencyLabel,
    @JsonKey(name: "unit_code") required String unitCode,
    @JsonKey(name: "unit_label") required String unitLabel,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) => _$ProductFromJson(json);
}

@freezed
class DataUser with _$DataUser {
  const factory DataUser({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "email") required String email,
  }) = _DataUser;

  factory DataUser.fromJson(Map<String, dynamic> json) => _$DataUserFromJson(json);
}

@freezed
class RetailSalesDetailModelUser with _$RetailSalesDetailModelUser {
  const factory RetailSalesDetailModelUser({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "email") required String email,
    @JsonKey(name: "phone_number") String? phoneNumber,
    @JsonKey(name: "avatar_url") String? avatarUrl,
    @JsonKey(name: "email_verified_at") required dynamic emailVerifiedAt,
    @JsonKey(name: "roles") required List<String> roles,
    @JsonKey(name: "created_at") required DateTime createdAt,
    @JsonKey(name: "updated_at") required DateTime updatedAt,
    @JsonKey(name: "company") required Company company,
  }) = _RetailSalesDetailModelUser;

  factory RetailSalesDetailModelUser.fromJson(Map<String, dynamic> json) => _$RetailSalesDetailModelUserFromJson(json);
}

@freezed
class Company with _$Company {
  const factory Company({
    @JsonKey(name: "id") required int id,
    @JsonKey(name: "name") required String name,
    @JsonKey(name: "trade_name") required dynamic tradeName,
    @JsonKey(name: "tax_number") required dynamic taxNumber,
    @JsonKey(name: "tax_office") required dynamic taxOffice,
    @JsonKey(name: "phone") String? phone,
    @JsonKey(name: "email") String? email,
    @JsonKey(name: "address") required dynamic address,
    @JsonKey(name: "is_active") required dynamic isActive,
  }) = _Company;

  factory Company.fromJson(Map<String, dynamic> json) => _$CompanyFromJson(json);
}
