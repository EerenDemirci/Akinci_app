import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:synclist/src/core/network/base_response.dart';
import 'package:synclist/src/core/network/rest_api_service.dart';
import 'package:synclist/src/features/Accounting/data/models/invoice_purchase_model.dart';

abstract class IInvoiceRepository {
  Future<BaseResponse<List<InvoicePurchaseModel>>?> getSalesInvoices({
    int? page,
    int? perPage,
    String? search,
    String? sort,
    String? direction,
    List<String>? filters,
  });
  
  Future<BaseResponse<List<InvoicePurchaseModel>>?> getPurchaseInvoices({
    int? page,
    int? perPage,
    String? search,
    String? sort,
    String? direction,
    List<String>? filters,
  });
  
  Future<BaseResponse<List<InvoicePurchaseModel>>?> getInboxInvoices({
    int? page,
    int? perPage,
    String? search,
    String? sort,
    String? direction,
    List<String>? filters,
  });
}

class InvoiceRepository extends IInvoiceRepository {
  @override
  Future<BaseResponse<List<InvoicePurchaseModel>>?> getSalesInvoices({
    int? page,
    int? perPage,
    String? search,
    String? sort,
    String? direction,
    List<String>? filters,
  }) async {
    try {
      // Per_page maksimum 100 ile sınırlandır (API limiti)
      final int limitedPerPage = (perPage ?? 10) > 100 ? 100 : (perPage ?? 10);
      
      // Build query parameters map
      final Map<String, dynamic> queryParams = {
        'page': page ?? 1,
        'per_page': limitedPerPage,
      };

      // Optional parameters - sadece null/empty değilse ekle
      if (direction != null && direction.isNotEmpty) {
        queryParams['direction'] = direction;
      }

      if (filters != null && filters.isNotEmpty) {
        queryParams['filters'] = filters; // ListFormat.multiCompatible ile filters[] formatında gönderilir
      }

      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }

      if (sort != null && sort.isNotEmpty) {
        queryParams['sort'] = sort;
      }

      if (kDebugMode) {
        print('📤 Sales Invoices API Request:');
        print('   URL: /company/invoices/sales');
        print('   Query Params: $queryParams');
      }
      
      // ListFormat.multiCompatible ile filters[] formatını kullanır
      final result = await RestApiService.instance.dio.get(
        '/company/invoices/sales',
        queryParameters: queryParams,
        options: Options(
          listFormat: ListFormat.multiCompatible,
        ),
      );
      
      if (kDebugMode) {
        print('📥 Sales Invoices API Response:');
        print('   Status Code: ${result.statusCode}');
      }

      // Handle non-JSON (e.g., HTML) responses gracefully
      final dynamic body = result.data;
      if (body is String) {
        final String trimmed = body.trimLeft();
        final bool looksJson = trimmed.startsWith('{') || trimmed.startsWith('[');
        if (!looksJson) {
          return BaseResponse<List<InvoicePurchaseModel>>(
            data: [],
            message: 'Beklenmeyen yanıt formatı (HTML).',
            success: false,
          );
        }
      }

      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      // Boş liste durumunu özel olarak ele al
      final dynamic data = jsonMap['data'];
      if (data == null || (data is List && data.isEmpty)) {
        return BaseResponse<List<InvoicePurchaseModel>>(
          data: [],
          message: jsonMap['message'] as String? ?? 'Satış faturaları başarıyla getirildi.',
          success: jsonMap['success'] as bool? ?? true,
          meta: null, // Meta'yı BaseResponse.fromJson'a bırak
        );
      }

      return BaseResponse<List<InvoicePurchaseModel>>.fromJson(
        jsonMap,
        (json) {
          if (json == null) return <InvoicePurchaseModel>[];
          final List<dynamic> list = json is List ? json : [];
          return list.map((item) {
            try {
              return InvoicePurchaseModel.fromJson(item as Map<String, dynamic>);
            } catch (e) {
              if (kDebugMode) {
                print('❌ Fatura parse edilirken hata: $e');
                print('   Item: $item');
              }
              rethrow;
            }
          }).toList();
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Satış faturaları alınırken hata: $e');
      }
      // Hata durumunda boş liste döndür (null yerine)
      return BaseResponse<List<InvoicePurchaseModel>>(
        data: [],
        message: 'Satış faturaları getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<List<InvoicePurchaseModel>>?> getPurchaseInvoices({
    int? page,
    int? perPage,
    String? search,
    String? sort,
    String? direction,
    List<String>? filters,
  }) async {
    try {
      // Per_page maksimum 100 ile sınırlandır (API limiti)
      final int limitedPerPage = (perPage ?? 10) > 100 ? 100 : (perPage ?? 10);
      
      // Build query parameters map
      final Map<String, dynamic> queryParams = {
        'page': page ?? 1,
        'per_page': limitedPerPage,
      };

      // Optional parameters - sadece null/empty değilse ekle
      if (direction != null && direction.isNotEmpty) {
        queryParams['direction'] = direction;
      }

      if (filters != null && filters.isNotEmpty) {
        queryParams['filters'] = filters; // ListFormat.multiCompatible ile filters[] formatında gönderilir
      }

      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }

      if (sort != null && sort.isNotEmpty) {
        queryParams['sort'] = sort;
      }

      if (kDebugMode) {
        print('📤 Purchase Invoices API Request:');
        print('   URL: /company/invoices/purchases');
        print('   Query Params: $queryParams');
      }
      
      // ListFormat.multiCompatible ile filters[] formatını kullanır
      final result = await RestApiService.instance.dio.get(
        '/company/invoices/purchases',
        queryParameters: queryParams,
        options: Options(
          listFormat: ListFormat.multiCompatible,
        ),
      );
      
      if (kDebugMode) {
        print('📥 Purchase Invoices API Response:');
        print('   Status Code: ${result.statusCode}');
      }

      // Handle non-JSON (e.g., HTML) responses gracefully
      final dynamic body = result.data;
      if (body is String) {
        final String trimmed = body.trimLeft();
        final bool looksJson = trimmed.startsWith('{') || trimmed.startsWith('[');
        if (!looksJson) {
          return BaseResponse<List<InvoicePurchaseModel>>(
            data: [],
            message: 'Beklenmeyen yanıt formatı (HTML).',
            success: false,
          );
        }
      }

      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      // Boş liste durumunu özel olarak ele al
      final dynamic data = jsonMap['data'];
      if (data == null || (data is List && data.isEmpty)) {
        return BaseResponse<List<InvoicePurchaseModel>>(
          data: [],
          message: jsonMap['message'] as String? ?? 'Gelen faturalar başarıyla getirildi.',
          success: jsonMap['success'] as bool? ?? true,
          meta: null, // Meta'yı BaseResponse.fromJson'a bırak
        );
      }

      return BaseResponse<List<InvoicePurchaseModel>>.fromJson(
        jsonMap,
        (json) {
          if (json == null) return <InvoicePurchaseModel>[];
          final List<dynamic> list = json is List ? json : [];
          return list.map((item) {
            try {
              return InvoicePurchaseModel.fromJson(item as Map<String, dynamic>);
            } catch (e) {
              if (kDebugMode) {
                print('❌ Fatura parse edilirken hata: $e');
                print('   Item: $item');
              }
              rethrow;
            }
          }).toList();
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Gelen faturalar alınırken hata: $e');
      }
      // Hata durumunda boş liste döndür (null yerine)
      return BaseResponse<List<InvoicePurchaseModel>>(
        data: [],
        message: 'Gelen faturalar getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<List<InvoicePurchaseModel>>?> getInboxInvoices({
    int? page,
    int? perPage,
    String? search,
    String? sort,
    String? direction,
    List<String>? filters,
  }) async {
    try {
      // Per_page maksimum 100 ile sınırlandır (API limiti)
      final int limitedPerPage = (perPage ?? 10) > 100 ? 100 : (perPage ?? 10);
      
      // Build query parameters map
      final Map<String, dynamic> queryParams = {
        'page': page ?? 1,
        'per_page': limitedPerPage,
      };

      // Optional parameters - sadece null/empty değilse ekle
      if (direction != null && direction.isNotEmpty) {
        queryParams['direction'] = direction;
      }

      if (filters != null && filters.isNotEmpty) {
        queryParams['filters'] = filters; // ListFormat.multiCompatible ile filters[] formatında gönderilir
      }

      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }

      if (sort != null && sort.isNotEmpty) {
        queryParams['sort'] = sort;
      }

      if (kDebugMode) {
        print('📤 Inbox Invoices API Request:');
        print('   URL: /company/invoices/inbox');
        print('   Query Params: $queryParams');
      }
      
      // ListFormat.multiCompatible ile filters[] formatını kullanır
      final result = await RestApiService.instance.dio.get(
        '/company/invoices/inbox',
        queryParameters: queryParams,
        options: Options(
          listFormat: ListFormat.multiCompatible,
        ),
      );
      
      if (kDebugMode) {
        print('📥 Inbox Invoices API Response:');
        print('   Status Code: ${result.statusCode}');
      }

      // Handle non-JSON (e.g., HTML) responses gracefully
      final dynamic body = result.data;
      if (body is String) {
        final String trimmed = body.trimLeft();
        final bool looksJson = trimmed.startsWith('{') || trimmed.startsWith('[');
        if (!looksJson) {
          return BaseResponse<List<InvoicePurchaseModel>>(
            data: [],
            message: 'Beklenmeyen yanıt formatı (HTML).',
            success: false,
          );
        }
      }

      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      // Boş liste durumunu özel olarak ele al
      final dynamic data = jsonMap['data'];
      if (data == null || (data is List && data.isEmpty)) {
        return BaseResponse<List<InvoicePurchaseModel>>(
          data: [],
          message: jsonMap['message'] as String? ?? 'Gelen faturalar başarıyla getirildi.',
          success: jsonMap['success'] as bool? ?? true,
          meta: null, // Meta'yı BaseResponse.fromJson'a bırak
        );
      }

      return BaseResponse<List<InvoicePurchaseModel>>.fromJson(
        jsonMap,
        (json) {
          if (json == null) return <InvoicePurchaseModel>[];
          final List<dynamic> list = json is List ? json : [];
          return list.map((item) {
            try {
              return InvoicePurchaseModel.fromJson(item as Map<String, dynamic>);
            } catch (e) {
              if (kDebugMode) {
                print('❌ Fatura parse edilirken hata: $e');
                print('   Item: $item');
              }
              rethrow;
            }
          }).toList();
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Gelen kutusu faturaları alınırken hata: $e');
      }
      // Hata durumunda boş liste döndür (null yerine)
      return BaseResponse<List<InvoicePurchaseModel>>(
        data: [],
        message: 'Gelen kutusu faturaları getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }
}

