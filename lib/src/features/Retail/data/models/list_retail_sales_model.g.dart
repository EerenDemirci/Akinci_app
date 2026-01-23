// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_retail_sales_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ListRetailSalesModelImpl _$$ListRetailSalesModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ListRetailSalesModelImpl(
      id: (json['id'] as num).toInt(),
      companyId: (json['company_id'] as num).toInt(),
      branchId: (json['branch_id'] as num).toInt(),
      userId: (json['user_id'] as num).toInt(),
      customerId: (json['customer_id'] as num).toInt(),
      saleNumber: json['sale_number'] as String,
      saleDate: DateTime.parse(json['sale_date'] as String),
      subtotalAmount: json['subtotal_amount'] as String,
      discountAmount: json['discount_amount'] as String,
      taxAmount: json['tax_amount'] as String,
      totalAmount: json['total_amount'] as String,
      currency: json['currency'] as String,
      paymentStatus: json['payment_status'] as String,
      status: json['status'] as String,
      pendingOrderSlot: (json['pending_order_slot'] as num?)?.toInt(),
      notes: json['notes'],
      invoiceId: json['invoice_id'],
      eodSessionId: (json['eod_session_id'] as num?)?.toInt(),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      deletedAt: json['deleted_at'],
      customer: Customer.fromJson(json['customer'] as Map<String, dynamic>),
      user: User.fromJson(json['user'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ListRetailSalesModelImplToJson(
        _$ListRetailSalesModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'company_id': instance.companyId,
      'branch_id': instance.branchId,
      'user_id': instance.userId,
      'customer_id': instance.customerId,
      'sale_number': instance.saleNumber,
      'sale_date': instance.saleDate.toIso8601String(),
      'subtotal_amount': instance.subtotalAmount,
      'discount_amount': instance.discountAmount,
      'tax_amount': instance.taxAmount,
      'total_amount': instance.totalAmount,
      'currency': instance.currency,
      'payment_status': instance.paymentStatus,
      'status': instance.status,
      'pending_order_slot': instance.pendingOrderSlot,
      'notes': instance.notes,
      'invoice_id': instance.invoiceId,
      'eod_session_id': instance.eodSessionId,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'deleted_at': instance.deletedAt,
      'customer': instance.customer,
      'user': instance.user,
    };

_$CustomerImpl _$$CustomerImplFromJson(Map<String, dynamic> json) =>
    _$CustomerImpl(
      id: (json['id'] as num).toInt(),
      companyId: (json['company_id'] as num).toInt(),
      branchId: (json['branch_id'] as num).toInt(),
      type: json['type'] as String,
      customerLegalType: json['customer_legal_type'] as String,
      tradeName: json['trade_name'],
      firstName: json['first_name'] as String?,
      lastName: json['last_name'] as String?,
      identityNumber: json['identity_number'],
      taxNumber: json['tax_number'],
      taxOffice: json['tax_office'],
      currencyPreferenceForCalculations:
          json['currency_preference_for_calculations'] as String,
      email: json['email'],
      isEInvoiceUser: json['is_e_invoice_user'],
      alias: json['alias'],
      phone: json['phone'],
      fax: json['fax'],
      address: json['address'],
      city: json['city'],
      district: json['district'],
      country: json['country'] as String,
      postalCode: json['postal_code'],
      bankAccounts: json['bank_accounts'],
      authorizedPersons: json['authorized_persons'],
      salesmanId: json['salesman_id'],
      isActive: json['is_active'] as bool,
      isDefaultRetailCustomer: json['is_default_retail_customer'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      deletedAt: json['deleted_at'],
      fullName: json['full_name'] as String,
      taxOrIdentityNumber: json['tax_or_identity_number'],
      gibAlias: json['gib_alias'],
    );

Map<String, dynamic> _$$CustomerImplToJson(_$CustomerImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'company_id': instance.companyId,
      'branch_id': instance.branchId,
      'type': instance.type,
      'customer_legal_type': instance.customerLegalType,
      'trade_name': instance.tradeName,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'identity_number': instance.identityNumber,
      'tax_number': instance.taxNumber,
      'tax_office': instance.taxOffice,
      'currency_preference_for_calculations':
          instance.currencyPreferenceForCalculations,
      'email': instance.email,
      'is_e_invoice_user': instance.isEInvoiceUser,
      'alias': instance.alias,
      'phone': instance.phone,
      'fax': instance.fax,
      'address': instance.address,
      'city': instance.city,
      'district': instance.district,
      'country': instance.country,
      'postal_code': instance.postalCode,
      'bank_accounts': instance.bankAccounts,
      'authorized_persons': instance.authorizedPersons,
      'salesman_id': instance.salesmanId,
      'is_active': instance.isActive,
      'is_default_retail_customer': instance.isDefaultRetailCustomer,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'deleted_at': instance.deletedAt,
      'full_name': instance.fullName,
      'tax_or_identity_number': instance.taxOrIdentityNumber,
      'gib_alias': instance.gibAlias,
    };

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      email: json['email'] as String,
      emailVerifiedAt: json['email_verified_at'],
      phoneNumber: json['phone_number'],
      technicalSupportAccess: (json['technical_support_access'] as num).toInt(),
      avatarPath: json['avatar_path'],
      companyId: json['company_id'],
      paytrUserToken: json['paytr_user_token'],
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
      avatarUrl: json['avatar_url'] as String,
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'email_verified_at': instance.emailVerifiedAt,
      'phone_number': instance.phoneNumber,
      'technical_support_access': instance.technicalSupportAccess,
      'avatar_path': instance.avatarPath,
      'company_id': instance.companyId,
      'paytr_user_token': instance.paytrUserToken,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
      'avatar_url': instance.avatarUrl,
    };

_$MetaImpl _$$MetaImplFromJson(Map<String, dynamic> json) => _$MetaImpl(
      searchableColumns: (json['searchableColumns'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      sortableColumns: (json['sortableColumns'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      filters: json['filters'] as List<dynamic>,
      availableFilters: (json['availableFilters'] as List<dynamic>)
          .map((e) => AvailableFilter.fromJson(e as Map<String, dynamic>))
          .toList(),
      exportables: json['exportables'] as List<dynamic>,
      aggregations: json['aggregations'],
      scoutEnabled: json['scoutEnabled'] as bool,
      currentPage: (json['current_page'] as num).toInt(),
      lastPage: (json['last_page'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      perPage: (json['per_page'] as num).toInt(),
      from: (json['from'] as num?)?.toInt(),
      to: (json['to'] as num?)?.toInt(),
      totalPages: (json['total_pages'] as num).toInt(),
      perPageOptions: (json['per_page_options'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      prefix: json['prefix'] as String,
      debounceDelay: (json['debounceDelay'] as num).toInt(),
    );

Map<String, dynamic> _$$MetaImplToJson(_$MetaImpl instance) =>
    <String, dynamic>{
      'searchableColumns': instance.searchableColumns,
      'sortableColumns': instance.sortableColumns,
      'filters': instance.filters,
      'availableFilters': instance.availableFilters,
      'exportables': instance.exportables,
      'aggregations': instance.aggregations,
      'scoutEnabled': instance.scoutEnabled,
      'current_page': instance.currentPage,
      'last_page': instance.lastPage,
      'total': instance.total,
      'per_page': instance.perPage,
      'from': instance.from,
      'to': instance.to,
      'total_pages': instance.totalPages,
      'per_page_options': instance.perPageOptions,
      'prefix': instance.prefix,
      'debounceDelay': instance.debounceDelay,
    };

_$AvailableFilterImpl _$$AvailableFilterImplFromJson(
        Map<String, dynamic> json) =>
    _$AvailableFilterImpl(
      type: json['type'] as String,
      column: json['column'] as String,
      label: json['label'] as String,
      options: (json['options'] as List<dynamic>)
          .map((e) => Option.fromJson(e as Map<String, dynamic>))
          .toList(),
      availableFilterDefault: json['default'],
      multiple: json['multiple'] as bool,
      placeholder: json['placeholder'] as String,
      selectedValue: json['selectedValue'],
    );

Map<String, dynamic> _$$AvailableFilterImplToJson(
        _$AvailableFilterImpl instance) =>
    <String, dynamic>{
      'type': instance.type,
      'column': instance.column,
      'label': instance.label,
      'options': instance.options,
      'default': instance.availableFilterDefault,
      'multiple': instance.multiple,
      'placeholder': instance.placeholder,
      'selectedValue': instance.selectedValue,
    };

_$OptionImpl _$$OptionImplFromJson(Map<String, dynamic> json) => _$OptionImpl(
      value: json['value'] as String,
      label: json['label'] as String,
    );

Map<String, dynamic> _$$OptionImplToJson(_$OptionImpl instance) =>
    <String, dynamic>{
      'value': instance.value,
      'label': instance.label,
    };
