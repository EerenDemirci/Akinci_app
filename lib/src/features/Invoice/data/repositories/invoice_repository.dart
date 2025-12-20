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

  Future<BaseResponse<InvoicePurchaseModel>?> getInvoiceDetail(int id);
  
  Future<BaseResponse<dynamic>?> downloadInvoicePDF(int id);
  
  Future<BaseResponse<dynamic>?> downloadInvoiceReceipt(int id);
  
  Future<BaseResponse<dynamic>?> downloadInvoiceXML(int id);
  
  Future<BaseResponse<dynamic>?> cancelInvoice(int id, {String? reason});
  
  Future<BaseResponse<dynamic>?> sendInvoice(int id);
  
  Future<BaseResponse<InvoicePurchaseModel>?> createInvoice(Map<String, dynamic> invoiceData);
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

  @override
  Future<BaseResponse<InvoicePurchaseModel>?> getInvoiceDetail(int id) async {
    try {
      if (kDebugMode) {
        print('📤 Invoice Detail API Request:');
        print('   URL: /company/invoices/$id');
      }

      final result = await RestApiService.instance.dio.get(
        '/company/invoices/$id',
      );

      if (kDebugMode) {
        print('📥 Invoice Detail API Response:');
        print('   Status Code: ${result.statusCode}');
      }

      final dynamic body = result.data;
      if (body is String) {
        final String trimmed = body.trimLeft();
        final bool looksJson = trimmed.startsWith('{') || trimmed.startsWith('[');
        if (!looksJson) {
          return BaseResponse<InvoicePurchaseModel>(
            data: null,
            message: 'Beklenmeyen yanıt formatı (HTML).',
            success: false,
          );
        }
      }

      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      // Debug: API response'unu yazdır
      if (kDebugMode) {
        print('📦 Invoice Detail API Response Data:');
        if (jsonMap['data'] != null && jsonMap['data'] is Map) {
          final data = jsonMap['data'] as Map<String, dynamic>;
          if (data['items'] != null) {
            print('   Items count: ${(data['items'] as List).length}');
            if ((data['items'] as List).isNotEmpty) {
              print('   First item structure: ${(data['items'] as List).first}');
            }
          } else {
            print('   ⚠️ Items field not found in response');
          }
        }
      }

      return BaseResponse<InvoicePurchaseModel>.fromJson(
        jsonMap,
        (json) {
          if (json == null) {
            throw Exception('Fatura detay verisi bulunamadı');
          }
          try {
            return InvoicePurchaseModel.fromJson(json as Map<String, dynamic>);
          } catch (e) {
            if (kDebugMode) {
              print('❌ Fatura detay parse edilirken hata: $e');
              print('   Item: $json');
            }
            rethrow;
          }
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Fatura detay alınırken hata: $e');
      }
      return BaseResponse<InvoicePurchaseModel>(
        data: null,
        message: 'Fatura detayı getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> downloadInvoicePDF(int id) async {
    try {
      if (kDebugMode) {
        print('📤 Download Invoice PDF API Request:');
        print('   URL: /company/invoices/$id/download-pdf');
      }

      final result = await RestApiService.instance.dio.get(
        '/company/invoices/$id/download-pdf',
      );

      if (kDebugMode) {
        print('📥 Download Invoice PDF API Response:');
        print('   Status Code: ${result.statusCode}');
        print('   Response Data: ${result.data}');
      }

      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) {
          if (json == null) return null;
          return json as Map<String, dynamic>;
        },
      );
    } on DioException catch (e) {
      if (kDebugMode) {
        print('❌ PDF indirme hatası: $e');
        if (e.response != null) {
          print('   Response Status: ${e.response!.statusCode}');
          print('   Response Data: ${e.response!.data}');
        }
      }
      return BaseResponse<dynamic>(
        data: null,
        message: e.response?.data['message'] ?? 'PDF indirilirken bir hata oluştu: ${e.message}',
        success: false,
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ PDF indirme hatası: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'PDF indirilirken beklenmeyen bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> downloadInvoiceReceipt(int id) async {
    try {
      // Receipt için de PDF endpoint'ini kullanıyoruz (muhtemelen aynı)
      // Eğer farklı bir endpoint varsa burayı güncelleyebiliriz
      if (kDebugMode) {
        print('📤 Download Invoice Receipt API Request:');
        print('   URL: /company/invoices/$id/download-pdf');
      }

      final result = await RestApiService.instance.dio.get(
        '/company/invoices/$id/download-pdf',
      );

      if (kDebugMode) {
        print('📥 Download Invoice Receipt API Response:');
        print('   Status Code: ${result.statusCode}');
        print('   Response Data: ${result.data}');
      }

      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) {
          if (json == null) return null;
          return json as Map<String, dynamic>;
        },
      );
    } on DioException catch (e) {
      if (kDebugMode) {
        print('❌ Fiş indirme hatası: $e');
        if (e.response != null) {
          print('   Response Status: ${e.response!.statusCode}');
          print('   Response Data: ${e.response!.data}');
        }
      }
      return BaseResponse<dynamic>(
        data: null,
        message: e.response?.data['message'] ?? 'Fiş indirilirken bir hata oluştu: ${e.message}',
        success: false,
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Fiş indirme hatası: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Fiş indirilirken beklenmeyen bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> downloadInvoiceXML(int id) async {
    try {
      if (kDebugMode) {
        print('📤 Download Invoice XML API Request:');
        print('   URL: /company/invoices/$id/download-ubl');
      }

      final result = await RestApiService.instance.dio.get(
        '/company/invoices/$id/download-ubl',
      );

      if (kDebugMode) {
        print('📥 Download Invoice XML API Response:');
        print('   Status Code: ${result.statusCode}');
        print('   Response Data: ${result.data}');
      }

      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) {
          if (json == null) return null;
          return json as Map<String, dynamic>;
        },
      );
    } on DioException catch (e) {
      if (kDebugMode) {
        print('❌ XML indirme hatası: $e');
        if (e.response != null) {
          print('   Response Status: ${e.response!.statusCode}');
          print('   Response Data: ${e.response!.data}');
        }
      }
      return BaseResponse<dynamic>(
        data: null,
        message: e.response?.data['message'] ?? 'XML indirilirken bir hata oluştu: ${e.message}',
        success: false,
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ XML indirme hatası: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'XML indirilirken beklenmeyen bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> cancelInvoice(int id, {String? reason}) async {
    try {
      if (kDebugMode) {
        print('📤 Cancel Invoice API Request:');
        print('   URL: /company/invoices/$id/cancel');
        print('   Reason: $reason');
      }

      final result = await RestApiService.instance.dio.post(
        '/company/invoices/$id/cancel',
        data: {
          if (reason != null && reason.isNotEmpty) 'reason': reason,
        },
      );

      if (kDebugMode) {
        print('📥 Cancel Invoice API Response:');
        print('   Status Code: ${result.statusCode}');
      }

      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) => json,
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Fatura iptal hatası: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Fatura iptal edilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> sendInvoice(int id) async {
    try {
      if (kDebugMode) {
        print('📤 Send Invoice API Request:');
        print('   URL: /company/invoices/$id/send');
      }

      final result = await RestApiService.instance.dio.post(
        '/company/invoices/$id/send',
      );

      if (kDebugMode) {
        print('📥 Send Invoice API Response:');
        print('   Status Code: ${result.statusCode}');
      }

      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) => json,
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Fatura gönderme hatası: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Fatura gönderilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<InvoicePurchaseModel>?> createInvoice(Map<String, dynamic> invoiceData) async {
    try {
      if (kDebugMode) {
        print('📤 Create Invoice API Request:');
        print('   URL: /company/invoices');
        print('   Data: $invoiceData');
      }

      final result = await RestApiService.instance.dio.post(
        '/company/invoices',
        data: invoiceData,
      );

      if (kDebugMode) {
        print('📥 Create Invoice API Response:');
        print('   Status Code: ${result.statusCode}');
        print('   Response Data: ${result.data}');
      }

      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      return BaseResponse<InvoicePurchaseModel>.fromJson(
        jsonMap,
        (json) {
          if (json == null) {
            throw Exception('Invoice data is null');
          }
          final Map<String, dynamic> dataMap =
              json is String ? jsonDecode(json) as Map<String, dynamic> : json as Map<String, dynamic>;
          return InvoicePurchaseModel.fromJson(dataMap);
        },
      );
    } on DioException catch (e) {
      if (kDebugMode) {
        print('❌ Fatura oluşturma hatası: $e');
        if (e.response != null) {
          print('   Response Status: ${e.response!.statusCode}');
          print('   Response Data: ${e.response!.data}');
        }
      }
      return BaseResponse<InvoicePurchaseModel>(
        data: null,
        message: e.response?.data['message'] ?? 'Fatura oluşturulurken bir hata oluştu: ${e.message}',
        success: false,
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Fatura oluşturma hatası: $e');
      }
      return BaseResponse<InvoicePurchaseModel>(
        data: null,
        message: 'Fatura oluşturulurken beklenmeyen bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }
}

