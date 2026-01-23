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
  
  Future<BaseResponse<InvoicePurchaseModel>?> checkInvoiceStatus(int id);
  
  Future<BaseResponse<dynamic>?> getProductSuggestions(int invoiceId, {String? itemId});
  
  Future<BaseResponse<InvoicePurchaseModel>?> respondToInvoice(int id, {required String action, String? description});
  
  Future<BaseResponse<InvoicePurchaseModel>?> cancelDraftInvoice(int id);
  
  Future<BaseResponse<InvoicePurchaseModel>?> cancelEarchiveInvoice(int id);
  
  Future<BaseResponse<InvoicePurchaseModel>?> createInvoiceFromSale(int saleId, {String? profile, String? selectedAlias, String? notes});
  
  Future<BaseResponse<InvoicePurchaseModel>?> importInvoiceProcess(int id, {required bool isApproved, List<Map<String, dynamic>>? itemMatches});
  
  Future<BaseResponse<dynamic>?> createProductFromInvoiceItem(int invoiceId, {required int invoiceItemId, required String productName, required double unitPrice});
  
  Future<BaseResponse<InvoicePurchaseModel>?> updateInvoice(int id, Map<String, dynamic> invoiceData);
  
  Future<BaseResponse<dynamic>?> deleteInvoice(int id);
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
        print('\n❌ ========== FATURA OLUŞTURMA HATASI ==========');
        print('   Exception Type: ${e.type}');
        print('   Message: ${e.message}');
        
        if (e.response != null) {
          print('   Response Status: ${e.response!.statusCode}');
          print('   Response Headers: ${e.response!.headers}');
          print('   Response Data:');
          try {
            final responseData = e.response!.data;
            if (responseData is Map) {
              responseData.forEach((key, value) {
                print('      $key: $value');
              });
              
              // Errors varsa detaylı göster
              if (responseData.containsKey('errors') && responseData['errors'] != null) {
                print('   📋 Validation Errors:');
                final errors = responseData['errors'];
                if (errors is Map) {
                  errors.forEach((key, value) {
                    print('      $key: $value');
                  });
                } else {
                  print('      $errors');
                }
              }
            } else {
              print('      $responseData');
            }
          } catch (err) {
            print('      ❌ Response data parse hatası: $err');
            print('      Raw data: ${e.response!.data}');
          }
        } else {
          print('   ⚠️ Response yok (network hatası olabilir)');
        }
        
          print('   Request URL: ${e.requestOptions.uri}');
          print('   Request Method: ${e.requestOptions.method}');
          print('   Request Data:');
          try {
            final requestData = e.requestOptions.data;
            if (requestData is Map) {
              // Sadece önemli alanları göster
              if (requestData.containsKey('customer')) {
                print('      customer: ${requestData['customer']}');
              }
              if (requestData.containsKey('details')) {
                print('      details: ${requestData['details']}');
              }
              if (requestData.containsKey('lines')) {
                print('      lines: ${(requestData['lines'] as List).length} adet');
              }
            } else {
              print('      ${requestData.toString().substring(0, requestData.toString().length > 200 ? 200 : requestData.toString().length)}');
            }
          } catch (err) {
            print('      ❌ Request data parse hatası: $err');
        }
        print('===============================================\n');
      }
      
      String errorMessage = 'Fatura oluşturulurken bir hata oluştu: ${e.message}';
      if (e.response?.data is Map) {
        final responseData = e.response!.data as Map;
        if (responseData.containsKey('message')) {
          errorMessage = responseData['message'].toString();
        }
      }
      
      return BaseResponse<InvoicePurchaseModel>(
        data: null,
        message: errorMessage,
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

  @override
  Future<BaseResponse<InvoicePurchaseModel>?> checkInvoiceStatus(int id) async {
    try {
      if (kDebugMode) {
        print('📤 Check Invoice Status API Request:');
        print('   URL: /company/invoices/$id/check-status');
      }

      final result = await RestApiService.instance.dio.get(
        '/company/invoices/$id/check-status',
      );

      if (kDebugMode) {
        print('📥 Check Invoice Status API Response:');
        print('   Status Code: ${result.statusCode}');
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
          return InvoicePurchaseModel.fromJson(json as Map<String, dynamic>);
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Check invoice status hatası: $e');
      }
      return BaseResponse<InvoicePurchaseModel>(
        data: null,
        message: 'Fatura durumu kontrol edilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> getProductSuggestions(int invoiceId, {String? itemId}) async {
    try {
      if (kDebugMode) {
        print('📤 Get Product Suggestions API Request:');
        print('   URL: /company/invoices/$invoiceId/product-suggestions');
        if (itemId != null) print('   Item ID: $itemId');
      }

      final Map<String, dynamic> queryParams = {};
      if (itemId != null && itemId.isNotEmpty) {
        queryParams['item_id'] = itemId;
      }

      final result = await RestApiService.instance.dio.get(
        '/company/invoices/$invoiceId/product-suggestions',
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );

      if (kDebugMode) {
        print('📥 Get Product Suggestions API Response:');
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
        print('❌ Get product suggestions hatası: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Ürün önerileri alınırken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<InvoicePurchaseModel>?> respondToInvoice(int id, {required String action, String? description}) async {
    try {
      if (kDebugMode) {
        print('📤 Respond to Invoice API Request:');
        print('   URL: /company/invoices/$id/respond');
        print('   Action: $action');
      }

      final result = await RestApiService.instance.dio.post(
        '/company/invoices/$id/respond',
        data: {
          'action': action,
          if (description != null && description.isNotEmpty) 'description': description,
        },
      );

      if (kDebugMode) {
        print('📥 Respond to Invoice API Response:');
        print('   Status Code: ${result.statusCode}');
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
          return InvoicePurchaseModel.fromJson(json as Map<String, dynamic>);
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Respond to invoice hatası: $e');
      }
      return BaseResponse<InvoicePurchaseModel>(
        data: null,
        message: 'Faturaya yanıt verilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<InvoicePurchaseModel>?> cancelDraftInvoice(int id) async {
    try {
      if (kDebugMode) {
        print('📤 Cancel Draft Invoice API Request:');
        print('   URL: /company/invoices/$id/cancel-draft');
      }

      final result = await RestApiService.instance.dio.post(
        '/company/invoices/$id/cancel-draft',
      );

      if (kDebugMode) {
        print('📥 Cancel Draft Invoice API Response:');
        print('   Status Code: ${result.statusCode}');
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
          return InvoicePurchaseModel.fromJson(json as Map<String, dynamic>);
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Cancel draft invoice hatası: $e');
      }
      return BaseResponse<InvoicePurchaseModel>(
        data: null,
        message: 'Fatura taslağı iptal edilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<InvoicePurchaseModel>?> cancelEarchiveInvoice(int id) async {
    try {
      if (kDebugMode) {
        print('📤 Cancel E-Archive Invoice API Request:');
        print('   URL: /company/invoices/$id/cancel-earchive');
      }

      final result = await RestApiService.instance.dio.post(
        '/company/invoices/$id/cancel-earchive',
      );

      if (kDebugMode) {
        print('📥 Cancel E-Archive Invoice API Response:');
        print('   Status Code: ${result.statusCode}');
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
          return InvoicePurchaseModel.fromJson(json as Map<String, dynamic>);
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Cancel e-archive invoice hatası: $e');
      }
      return BaseResponse<InvoicePurchaseModel>(
        data: null,
        message: 'e-Arşiv faturası iptal edilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<InvoicePurchaseModel>?> createInvoiceFromSale(int saleId, {String? profile, String? selectedAlias, String? notes}) async {
    try {
      if (kDebugMode) {
        print('📤 Create Invoice From Sale API Request:');
        print('   URL: /company/invoices/create-from-sale/$saleId');
      }

      final result = await RestApiService.instance.dio.post(
        '/company/invoices/create-from-sale/$saleId',
        data: {
          if (profile != null && profile.isNotEmpty) 'profile': profile,
          if (selectedAlias != null && selectedAlias.isNotEmpty) 'selected_alias': selectedAlias,
          if (notes != null && notes.isNotEmpty) 'notes': notes,
        },
      );

      if (kDebugMode) {
        print('📥 Create Invoice From Sale API Response:');
        print('   Status Code: ${result.statusCode}');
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
          return InvoicePurchaseModel.fromJson(json as Map<String, dynamic>);
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Create invoice from sale hatası: $e');
      }
      return BaseResponse<InvoicePurchaseModel>(
        data: null,
        message: 'Perakende satışından fatura oluşturulurken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<InvoicePurchaseModel>?> importInvoiceProcess(int id, {required bool isApproved, List<Map<String, dynamic>>? itemMatches}) async {
    try {
      if (kDebugMode) {
        print('📤 Import Invoice Process API Request:');
        print('   URL: /company/invoices/$id/import-process');
      }

      final result = await RestApiService.instance.dio.post(
        '/company/invoices/$id/import-process',
        data: {
          'is_approved': isApproved,
          if (itemMatches != null && itemMatches.isNotEmpty) 'item_matches': itemMatches,
        },
      );

      if (kDebugMode) {
        print('📥 Import Invoice Process API Response:');
        print('   Status Code: ${result.statusCode}');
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
          return InvoicePurchaseModel.fromJson(json as Map<String, dynamic>);
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Import invoice process hatası: $e');
      }
      return BaseResponse<InvoicePurchaseModel>(
        data: null,
        message: 'Fatura içe aktarılırken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> createProductFromInvoiceItem(int invoiceId, {required int invoiceItemId, required String productName, required double unitPrice}) async {
    try {
      if (kDebugMode) {
        print('📤 Create Product From Invoice Item API Request:');
        print('   URL: /company/invoices/$invoiceId/create-product');
      }

      final result = await RestApiService.instance.dio.post(
        '/company/invoices/$invoiceId/create-product',
        data: {
          'invoice_item_id': invoiceItemId,
          'product_name': productName,
          'unit_price': unitPrice,
        },
      );

      if (kDebugMode) {
        print('📥 Create Product From Invoice Item API Response:');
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
        print('❌ Create product from invoice item hatası: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Fatura kaleminden ürün oluşturulurken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<InvoicePurchaseModel>?> updateInvoice(int id, Map<String, dynamic> invoiceData) async {
    try {
      if (kDebugMode) {
        print('📤 Update Invoice API Request:');
        print('   URL: /company/invoices/$id');
        print('   Data: $invoiceData');
      }

      final result = await RestApiService.instance.dio.put(
        '/company/invoices/$id',
        data: invoiceData,
      );

      if (kDebugMode) {
        print('📥 Update Invoice API Response:');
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
          return InvoicePurchaseModel.fromJson(json as Map<String, dynamic>);
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Update invoice hatası: $e');
      }
      return BaseResponse<InvoicePurchaseModel>(
        data: null,
        message: 'Fatura güncellenirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> deleteInvoice(int id) async {
    try {
      if (kDebugMode) {
        print('📤 Delete Invoice API Request:');
        print('   URL: /company/invoices/$id');
      }

      final result = await RestApiService.instance.dio.delete(
        '/company/invoices/$id',
      );

      if (kDebugMode) {
        print('📥 Delete Invoice API Response:');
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
        print('❌ Delete invoice hatası: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Fatura silinirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }
}

