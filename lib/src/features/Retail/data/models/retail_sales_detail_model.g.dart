// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'retail_sales_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RetailSalesDetailModelImpl _$$RetailSalesDetailModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RetailSalesDetailModelImpl(
      id: (json['id'] as num).toInt(),
      companyId: (json['company_id'] as num).toInt(),
      branchId: (json['branch_id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      user: DataUser.fromJson(json['user'] as Map<String, dynamic>),
      customerId: (json['customer_id'] as num).toInt(),
      customer: Customer.fromJson(json['customer'] as Map<String, dynamic>),
      saleNumber: json['sale_number'] as String,
      saleDate: DateTime.parse(json['sale_date'] as String),
      formattedSaleDate: json['formatted_sale_date'] as String,
      subtotalAmount: json['subtotal_amount'] as num? ?? 0,
      totalDiscountExclusive: json['total_discount_exclusive'] as num? ?? 0,
      totalDiscountInclusive: json['total_discount_inclusive'] as num? ?? 0,
      taxAmount: json['tax_amount'] as num? ?? 0,
      totalAmount: json['total_amount'] as num? ?? 0,
      currency: json['currency'] as String,
      currencyLabel: json['currency_label'] as String,
      currencySymbol: json['currency_symbol'] as String,
      paymentStatus: json['payment_status'] as String,
      paymentStatusLabel: json['payment_status_label'] as String,
      status: json['status'] as String,
      statusLabel: json['status_label'] as String,
      notes: json['notes'],
      invoiceId: json['invoice_id'],
      items: (json['items'] as List<dynamic>)
          .map((e) => Item.fromJson(e as Map<String, dynamic>))
          .toList(),
      financialTransactions: (json['financial_transactions'] as List<dynamic>)
          .map((e) => FinancialTransaction.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$RetailSalesDetailModelImplToJson(
        _$RetailSalesDetailModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'company_id': instance.companyId,
      'branch_id': instance.branchId,
      'user_id': instance.userId,
      'user': instance.user,
      'customer_id': instance.customerId,
      'customer': instance.customer,
      'sale_number': instance.saleNumber,
      'sale_date': instance.saleDate.toIso8601String(),
      'formatted_sale_date': instance.formattedSaleDate,
      'subtotal_amount': instance.subtotalAmount,
      'total_discount_exclusive': instance.totalDiscountExclusive,
      'total_discount_inclusive': instance.totalDiscountInclusive,
      'tax_amount': instance.taxAmount,
      'total_amount': instance.totalAmount,
      'currency': instance.currency,
      'currency_label': instance.currencyLabel,
      'currency_symbol': instance.currencySymbol,
      'payment_status': instance.paymentStatus,
      'payment_status_label': instance.paymentStatusLabel,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'notes': instance.notes,
      'invoice_id': instance.invoiceId,
      'items': instance.items,
      'financial_transactions': instance.financialTransactions,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

_$CustomerImpl _$$CustomerImplFromJson(Map<String, dynamic> json) =>
    _$CustomerImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String?,
      tradeName: json['trade_name'],
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      phone: json['phone'],
      type: json['type'] as String,
      typeLabel: json['type_label'] as String,
      isDefaultRetailCustomer: json['is_default_retail_customer'] as bool,
      fullName: json['full_name'] as String,
      taxOrIdentityNumber: json['tax_or_identity_number'],
      email: json['email'],
      address: json['address'],
    );

Map<String, dynamic> _$$CustomerImplToJson(_$CustomerImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'trade_name': instance.tradeName,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'phone': instance.phone,
      'type': instance.type,
      'type_label': instance.typeLabel,
      'is_default_retail_customer': instance.isDefaultRetailCustomer,
      'full_name': instance.fullName,
      'tax_or_identity_number': instance.taxOrIdentityNumber,
      'email': instance.email,
      'address': instance.address,
    };

_$FinancialTransactionImpl _$$FinancialTransactionImplFromJson(
        Map<String, dynamic> json) =>
    _$FinancialTransactionImpl(
      id: (json['id'] as num).toInt(),
      companyId: (json['company_id'] as num).toInt(),
      branchId: (json['branch_id'] as num).toInt(),
      customerId: (json['customer_id'] as num).toInt(),
      cashBoxId: (json['cash_box_id'] as num?)?.toInt(),
      referenceableId: (json['referenceable_id'] as num?)?.toInt(),
      referenceableType: json['referenceable_type'] as String?,
      referenceableTypeLabel: json['referenceable_type_label'] as String?,
      transactionType: json['transaction_type'] as String,
      transactionTypeLabel: json['transaction_type_label'] as String,
      transactionTypeColor: json['transaction_type_color'] as String?,
      paymentMethodType: json['payment_method_type'] as String,
      paymentMethodTypeLabel: json['payment_method_type_label'] as String,
      paymentDetailableId: json['payment_detailable_id'],
      paymentDetailableType: json['payment_detailable_type'],
      amount: json['amount'] as num? ?? 0,
      formattedAmount: json['formatted_amount'] as String,
      currency: json['currency'] as String,
      currencyLabel: json['currency_label'] as String,
      currencySymbol: json['currency_symbol'] as String,
      exchangeRate: json['exchange_rate'] as num? ?? 1,
      transactionDate: DateTime.parse(json['transaction_date'] as String),
      formattedTransactionDate: json['formatted_transaction_date'] as String,
      dueDate: json['due_date'],
      formattedDueDate: json['formatted_due_date'],
      description: json['description'] as String?,
      referenceDocumentNo: json['reference_document_no'],
      status: json['status'] as String,
      statusLabel: json['status_label'] as String,
      createdByUserId: (json['created_by_user_id'] as num).toInt(),
      approvedByUserId: json['approved_by_user_id'],
      approvalDate: json['approval_date'],
      formattedApprovalDate: json['formatted_approval_date'],
      createdAt: DateTime.parse(json['created_at'] as String),
      formattedCreatedAt: json['formatted_created_at'] as String,
      updatedAt: DateTime.parse(json['updated_at'] as String),
      formattedUpdatedAt: json['formatted_updated_at'] as String,
    );

Map<String, dynamic> _$$FinancialTransactionImplToJson(
        _$FinancialTransactionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'company_id': instance.companyId,
      'branch_id': instance.branchId,
      'customer_id': instance.customerId,
      'cash_box_id': instance.cashBoxId,
      'referenceable_id': instance.referenceableId,
      'referenceable_type': instance.referenceableType,
      'referenceable_type_label': instance.referenceableTypeLabel,
      'transaction_type': instance.transactionType,
      'transaction_type_label': instance.transactionTypeLabel,
      'transaction_type_color': instance.transactionTypeColor,
      'payment_method_type': instance.paymentMethodType,
      'payment_method_type_label': instance.paymentMethodTypeLabel,
      'payment_detailable_id': instance.paymentDetailableId,
      'payment_detailable_type': instance.paymentDetailableType,
      'amount': instance.amount,
      'formatted_amount': instance.formattedAmount,
      'currency': instance.currency,
      'currency_label': instance.currencyLabel,
      'currency_symbol': instance.currencySymbol,
      'exchange_rate': instance.exchangeRate,
      'transaction_date': instance.transactionDate.toIso8601String(),
      'formatted_transaction_date': instance.formattedTransactionDate,
      'due_date': instance.dueDate,
      'formatted_due_date': instance.formattedDueDate,
      'description': instance.description,
      'reference_document_no': instance.referenceDocumentNo,
      'status': instance.status,
      'status_label': instance.statusLabel,
      'created_by_user_id': instance.createdByUserId,
      'approved_by_user_id': instance.approvedByUserId,
      'approval_date': instance.approvalDate,
      'formatted_approval_date': instance.formattedApprovalDate,
      'created_at': instance.createdAt.toIso8601String(),
      'formatted_created_at': instance.formattedCreatedAt,
      'updated_at': instance.updatedAt.toIso8601String(),
      'formatted_updated_at': instance.formattedUpdatedAt,
    };

_$ItemImpl _$$ItemImplFromJson(Map<String, dynamic> json) => _$ItemImpl(
      id: (json['id'] as num).toInt(),
      saleId: (json['sale_id'] as num).toInt(),
      productId: (json['product_id'] as num).toInt(),
      product: Product.fromJson(json['product'] as Map<String, dynamic>),
      productVariationId: json['product_variation_id'],
      productVariation: json['product_variation'],
      productName: json['product_name'] as String,
      variationName: json['variation_name'],
      quantity: json['quantity'] as num? ?? 0,
      unitPrice: json['unit_price'] as num? ?? 0,
      subtotal: json['subtotal'] as num? ?? 0,
      discountPerUnit: json['discount_per_unit'] as num? ?? 0,
      discountType: json['discount_type'] as String,
      totalDiscount: json['total_discount'] as num? ?? 0,
      discountAmountExclusive: json['discount_amount_exclusive'] as num? ?? 0,
      taxableAmount: json['taxable_amount'] as num? ?? 0,
      taxRate: json['tax_rate'] as num? ?? 0,
      taxAmount: json['tax_amount'] as num? ?? 0,
      totalItemPrice: json['total_item_price'] as num? ?? 0,
    );

Map<String, dynamic> _$$ItemImplToJson(_$ItemImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'sale_id': instance.saleId,
      'product_id': instance.productId,
      'product': instance.product,
      'product_variation_id': instance.productVariationId,
      'product_variation': instance.productVariation,
      'product_name': instance.productName,
      'variation_name': instance.variationName,
      'quantity': instance.quantity,
      'unit_price': instance.unitPrice,
      'subtotal': instance.subtotal,
      'discount_per_unit': instance.discountPerUnit,
      'discount_type': instance.discountType,
      'total_discount': instance.totalDiscount,
      'discount_amount_exclusive': instance.discountAmountExclusive,
      'taxable_amount': instance.taxableAmount,
      'tax_rate': instance.taxRate,
      'tax_amount': instance.taxAmount,
      'total_item_price': instance.totalItemPrice,
    };

_$ProductImpl _$$ProductImplFromJson(Map<String, dynamic> json) =>
    _$ProductImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      sku: json['sku'] as String?,
      barcode: json['barcode'] as String?,
      isWeighted: json['is_weighted'] as bool,
      retailSellingPrice: json['retail_selling_price'] as num? ?? 0,
      retailTaxRate: json['retail_tax_rate'] as String,
      retailTaxRateValue: json['retail_tax_rate_value'] as num? ?? 0,
      retailTaxRateLabel: json['retail_tax_rate_label'] as String,
      retailCurrency: json['retail_currency'] as String,
      retailCurrencyLabel: json['retail_currency_label'] as String,
      unitCode: json['unit_code'] as String,
      unitLabel: json['unit_label'] as String,
    );

Map<String, dynamic> _$$ProductImplToJson(_$ProductImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'sku': instance.sku,
      'barcode': instance.barcode,
      'is_weighted': instance.isWeighted,
      'retail_selling_price': instance.retailSellingPrice,
      'retail_tax_rate': instance.retailTaxRate,
      'retail_tax_rate_value': instance.retailTaxRateValue,
      'retail_tax_rate_label': instance.retailTaxRateLabel,
      'retail_currency': instance.retailCurrency,
      'retail_currency_label': instance.retailCurrencyLabel,
      'unit_code': instance.unitCode,
      'unit_label': instance.unitLabel,
    };

_$DataUserImpl _$$DataUserImplFromJson(Map<String, dynamic> json) =>
    _$DataUserImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      email: json['email'] as String,
    );

Map<String, dynamic> _$$DataUserImplToJson(_$DataUserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
    };

_$RetailSalesDetailModelUserImpl _$$RetailSalesDetailModelUserImplFromJson(
        Map<String, dynamic> json) =>
    _$RetailSalesDetailModelUserImpl(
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

Map<String, dynamic> _$$RetailSalesDetailModelUserImplToJson(
        _$RetailSalesDetailModelUserImpl instance) =>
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
