import 'package:flutter/foundation.dart';

class InvoicePurchaseModel {
  final int id;
  final String uuid;
  final dynamic invoiceNumber;
  final InvoiceStatus status;
  final InvoiceDirection direction;
  final InvoiceType type;
  final InvoiceProfile profile;
  final String issueDate;
  final String issueTime;
  final dynamic paymentDueDate;
  final String paymentDueDateLabel;
  final InvoiceCurrency currency;
  final InvoiceAmounts amounts;
  final List<String> notes;
  final InvoiceCustomer customer;
  final InvoiceRoutes routes;
  final InvoiceCan can;
  final List<InvoiceItem> items;
  final String formattedCreatedAt;
  final String formattedUpdatedAt;

  InvoicePurchaseModel({
    required this.id,
    required this.uuid,
    required this.invoiceNumber,
    required this.status,
    required this.direction,
    required this.type,
    required this.profile,
    required this.issueDate,
    required this.issueTime,
    required this.paymentDueDate,
    required this.paymentDueDateLabel,
    required this.currency,
    required this.amounts,
    required this.notes,
    required this.customer,
    required this.routes,
    required this.can,
    required this.items,
    required this.formattedCreatedAt,
    required this.formattedUpdatedAt,
  });

  factory InvoicePurchaseModel.fromJson(Map<String, dynamic> json) {
    return InvoicePurchaseModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      uuid: json['uuid'] as String? ?? '',
      invoiceNumber: json['invoice_number'],
      status: json['status'] != null && json['status'] is Map<String, dynamic>
          ? InvoiceStatus.fromJson(json['status'] as Map<String, dynamic>)
          : InvoiceStatus(value: '', label: ''),
      direction: json['direction'] != null && json['direction'] is Map<String, dynamic>
          ? InvoiceDirection.fromJson(json['direction'] as Map<String, dynamic>)
          : InvoiceDirection(value: '', label: ''),
      type: json['type'] != null && json['type'] is Map<String, dynamic>
          ? InvoiceType.fromJson(json['type'] as Map<String, dynamic>)
          : InvoiceType(value: '', label: ''),
      profile: json['profile'] != null && json['profile'] is Map<String, dynamic>
          ? InvoiceProfile.fromJson(json['profile'] as Map<String, dynamic>)
          : InvoiceProfile(value: '', label: ''),
      issueDate: json['issue_date'] as String? ?? '',
      issueTime: json['issue_time'] as String? ?? '',
      paymentDueDate: json['payment_due_date'],
      paymentDueDateLabel: json['payment_due_date_label'] as String? ?? '',
      currency: json['currency'] != null && json['currency'] is Map<String, dynamic>
          ? InvoiceCurrency.fromJson(json['currency'] as Map<String, dynamic>)
          : InvoiceCurrency(code: 'TRY', symbol: '₺'),
      amounts: json['amounts'] != null && json['amounts'] is Map<String, dynamic>
          ? InvoiceAmounts.fromJson(json['amounts'] as Map<String, dynamic>)
          : InvoiceAmounts(payableAmount: 0.0, taxExclusiveAmount: 0.0, taxAmount: 0.0),
      notes: (json['notes'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      customer: json['customer'] != null && json['customer'] is Map<String, dynamic>
          ? InvoiceCustomer.fromJson(json['customer'] as Map<String, dynamic>)
          : InvoiceCustomer(
              id: 0,
              name: '',
              tradeName: null,
              firstName: null,
              lastName: null,
              phone: '',
              type: '',
              typeLabel: '',
              isDefaultRetailCustomer: false,
              fullName: '',
              taxOrIdentityNumber: '',
              email: '',
              address: '',
            ),
      routes: json['routes'] != null && json['routes'] is Map<String, dynamic>
          ? InvoiceRoutes.fromJson(json['routes'] as Map<String, dynamic>)
          : InvoiceRoutes(),
      can: json['can'] != null && json['can'] is Map<String, dynamic>
          ? InvoiceCan.fromJson(json['can'] as Map<String, dynamic>)
          : InvoiceCan(
              update: false,
              delete: false,
              send: false,
              checkStatus: false,
              cancelEarchive: false,
              respond: false,
              import: false,
              download: false,
              sendMail: false,
            ),
      items: (json['items'] as List<dynamic>?)?.map((item) {
        try {
          return InvoiceItem.fromJson(item as Map<String, dynamic>);
        } catch (e) {
          return null;
        }
      }).whereType<InvoiceItem>().toList() ?? [],
      formattedCreatedAt: json['formatted_created_at'] as String? ?? '',
      formattedUpdatedAt: json['formatted_updated_at'] as String? ?? '',
    );
  }
}

class InvoiceItem {
  final int id;
  final String productName;
  final double quantity;
  final String unitLabel;
  final double unitPrice;
  final double subtotal;
  final double discountAmount;
  final double taxAmount;
  final double totalItemPrice;

  InvoiceItem({
    required this.id,
    required this.productName,
    required this.quantity,
    required this.unitLabel,
    required this.unitPrice,
    required this.subtotal,
    required this.discountAmount,
    required this.taxAmount,
    required this.totalItemPrice,
  });

  factory InvoiceItem.fromJson(Map<String, dynamic> json) {
    // Debug: JSON'u yazdır
    if (kDebugMode) {
      print('📦 InvoiceItem JSON: $json');
    }
    
    // Unit objesi: {code: PA, label: Paket}
    String unitLabel = 'Adet';
    if (json['unit'] != null && json['unit'] is Map) {
      final unit = json['unit'] as Map<String, dynamic>;
      unitLabel = unit['label'] as String? ?? 'Adet';
    } else if (json['unit_label'] != null) {
      unitLabel = json['unit_label'] as String;
    }
    
    // Product name: önce name, sonra product.name
    String productName = json['name'] as String? ?? '';
    if (productName.isEmpty && json['product'] != null && json['product'] is Map) {
      final product = json['product'] as Map<String, dynamic>;
      productName = product['name'] as String? ?? '';
    }
    if (productName.isEmpty) {
      productName = json['product_name'] as String? ?? '';
    }
    
    // Tax amount: tax_breakdowns array'inden topla
    double taxAmount = 0.0;
    if (json['tax_breakdowns'] != null && json['tax_breakdowns'] is List) {
      final taxBreakdowns = json['tax_breakdowns'] as List;
      for (final breakdown in taxBreakdowns) {
        if (breakdown is Map) {
          final amount = (breakdown['amount'] as num?)?.toDouble() ?? 0.0;
          taxAmount += amount;
        }
      }
    }
    // Eğer tax_breakdowns yoksa direkt tax_amount'u kullan
    if (taxAmount == 0.0) {
      taxAmount = (json['tax_amount'] as num?)?.toDouble() ?? 0.0;
    }
    
    // Subtotal: line_extension_amount veya subtotal
    final subtotal = (json['line_extension_amount'] as num?)?.toDouble() ?? 
                     (json['subtotal'] as num?)?.toDouble() ?? 0.0;
    
    // Discount: allowance_total_amount
    final discountAmount = (json['allowance_total_amount'] as num?)?.toDouble() ?? 
                          (json['discount_amount_exclusive'] as num?)?.toDouble() ?? 
                          (json['discount_amount'] as num?)?.toDouble() ?? 0.0;
    
    // Total: line_extension_amount + tax_amount (veya tax_inclusive_amount kullanılabilir)
    final totalItemPrice = subtotal + taxAmount;
    
    return InvoiceItem(
      id: (json['id'] as num?)?.toInt() ?? 0,
      productName: productName,
      quantity: (json['quantity'] as num?)?.toDouble() ?? 0.0,
      unitLabel: unitLabel,
      unitPrice: (json['unit_price'] as num?)?.toDouble() ?? 0.0,
      subtotal: subtotal,
      discountAmount: discountAmount,
      taxAmount: taxAmount,
      totalItemPrice: totalItemPrice,
    );
  }
}

class InvoiceStatus {
  final String value;
  final String label;

  InvoiceStatus({required this.value, required this.label});

  factory InvoiceStatus.fromJson(Map<String, dynamic> json) {
    return InvoiceStatus(
      value: json['value'] as String? ?? '',
      label: json['label'] as String? ?? '',
    );
  }
}

class InvoiceDirection {
  final String value;
  final String label;

  InvoiceDirection({required this.value, required this.label});

  factory InvoiceDirection.fromJson(Map<String, dynamic> json) {
    return InvoiceDirection(
      value: json['value'] as String? ?? '',
      label: json['label'] as String? ?? '',
    );
  }
}

class InvoiceType {
  final String value;
  final String label;

  InvoiceType({required this.value, required this.label});

  factory InvoiceType.fromJson(Map<String, dynamic> json) {
    return InvoiceType(
      value: json['value'] as String? ?? '',
      label: json['label'] as String? ?? '',
    );
  }
}

class InvoiceProfile {
  final String value;
  final String label;

  InvoiceProfile({required this.value, required this.label});

  factory InvoiceProfile.fromJson(Map<String, dynamic> json) {
    return InvoiceProfile(
      value: json['value'] as String? ?? '',
      label: json['label'] as String? ?? '',
    );
  }
}

class InvoiceCurrency {
  final String code;
  final String symbol;

  InvoiceCurrency({required this.code, required this.symbol});

  factory InvoiceCurrency.fromJson(Map<String, dynamic> json) {
    return InvoiceCurrency(
      code: json['code'] as String? ?? 'TRY',
      symbol: json['symbol'] as String? ?? '₺',
    );
  }
}

class InvoiceAmounts {
  final double payableAmount;
  final double taxExclusiveAmount;
  final double taxAmount;

  InvoiceAmounts({
    required this.payableAmount,
    required this.taxExclusiveAmount,
    required this.taxAmount,
  });

  factory InvoiceAmounts.fromJson(Map<String, dynamic> json) {
    return InvoiceAmounts(
      payableAmount: (json['payable_amount'] as num?)?.toDouble() ?? 0.0,
      taxExclusiveAmount: (json['tax_exclusive_amount'] as num?)?.toDouble() ?? 0.0,
      taxAmount: (json['tax_amount'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class InvoiceCustomer {
  final int id;
  final String name;
  final dynamic tradeName;
  final dynamic firstName;
  final dynamic lastName;
  final String phone;
  final String type;
  final String typeLabel;
  final bool isDefaultRetailCustomer;
  final String fullName;
  final String taxOrIdentityNumber;
  final String email;
  final String address;

  InvoiceCustomer({
    required this.id,
    required this.name,
    required this.tradeName,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.type,
    required this.typeLabel,
    required this.isDefaultRetailCustomer,
    required this.fullName,
    required this.taxOrIdentityNumber,
    required this.email,
    required this.address,
  });

  factory InvoiceCustomer.fromJson(Map<String, dynamic> json) {
    return InvoiceCustomer(
      id: (json['id'] as num?)?.toInt() ?? 0,
      name: json['name'] as String? ?? '',
      tradeName: json['trade_name'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      phone: json['phone'] as String? ?? '',
      type: json['type'] as String? ?? '',
      typeLabel: json['type_label'] as String? ?? '',
      isDefaultRetailCustomer: json['is_default_retail_customer'] as bool? ?? false,
      fullName: json['full_name'] as String? ?? '',
      taxOrIdentityNumber: json['tax_or_identity_number'] as String? ?? '',
      email: json['email'] as String? ?? '',
      address: json['address'] as String? ?? '',
    );
  }
}

class InvoiceRoutes {
  final String? show;
  final String? update;
  final String? destroy;
  final String? send;
  final String? checkStatus;
  final String? cancelDraft;
  final String? cancelEarchive;
  final String? respond;
  final String? downloadPdf;
  final String? downloadUbl;
  final String? importProcess;
  final String? productSuggestions;
  final String? createProduct;

  InvoiceRoutes({
    this.show,
    this.update,
    this.destroy,
    this.send,
    this.checkStatus,
    this.cancelDraft,
    this.cancelEarchive,
    this.respond,
    this.downloadPdf,
    this.downloadUbl,
    this.importProcess,
    this.productSuggestions,
    this.createProduct,
  });

  factory InvoiceRoutes.fromJson(Map<String, dynamic> json) {
    return InvoiceRoutes(
      show: json['show'] as String?,
      update: json['update'] as String?,
      destroy: json['destroy'] as String?,
      send: json['send'] as String?,
      checkStatus: json['check_status'] as String?,
      cancelDraft: json['cancel_draft'] as String?,
      cancelEarchive: json['cancel_earchive'] as String?,
      respond: json['respond'] as String?,
      downloadPdf: json['download_pdf'] as String?,
      downloadUbl: json['download_ubl'] as String?,
      importProcess: json['import_process'] as String?,
      productSuggestions: json['product_suggestions'] as String?,
      createProduct: json['create_product'] as String?,
    );
  }
}

class InvoiceCan {
  final bool update;
  final bool delete;
  final bool send;
  final bool checkStatus;
  final bool cancelEarchive;
  final bool respond;
  final bool import;
  final bool download;
  final bool sendMail;

  InvoiceCan({
    required this.update,
    required this.delete,
    required this.send,
    required this.checkStatus,
    required this.cancelEarchive,
    required this.respond,
    required this.import,
    required this.download,
    required this.sendMail,
  });

  factory InvoiceCan.fromJson(Map<String, dynamic> json) {
    return InvoiceCan(
      update: json['update'] as bool? ?? false,
      delete: json['delete'] as bool? ?? false,
      send: json['send'] as bool? ?? false,
      checkStatus: json['check_status'] as bool? ?? false,
      cancelEarchive: json['cancel_earchive'] as bool? ?? false,
      respond: json['respond'] as bool? ?? false,
      import: json['import'] as bool? ?? false,
      download: json['download'] as bool? ?? false,
      sendMail: json['send_mail'] as bool? ?? false,
    );
  }
}

