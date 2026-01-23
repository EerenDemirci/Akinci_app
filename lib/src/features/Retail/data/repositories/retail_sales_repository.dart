import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:synclist/src/core/network/base_response.dart';
import 'package:synclist/src/core/network/rest_api_service.dart';

abstract class IRetailSalesRepository {
  Future<BaseResponse<List<dynamic>>?> getRetailSales({
    int? page,
    int? perPage,
    String? search,
    String? sort,
    String? direction,
    List<String>? filters,
  });
  
  Future<BaseResponse<dynamic>?> getRetailSaleDetail(int saleId);
  
  Future<BaseResponse<dynamic>?> createRetailSale(Map<String, dynamic> data);
  
  Future<BaseResponse<dynamic>?> voidRetailSale(int saleId, {String? reason});
  
  Future<BaseResponse<dynamic>?> undoRetailSale(int saleId);
  
  Future<BaseResponse<dynamic>?> getPendingOrders();
  
  Future<BaseResponse<dynamic>?> getDraftOrderForSlot(int slotNumber);
  
  Future<BaseResponse<dynamic>?> updateDraftOrder(Map<String, dynamic> data);
  
  Future<BaseResponse<dynamic>?> getScaleWeight();
}

class RetailSalesRepository extends IRetailSalesRepository {
  @override
  Future<BaseResponse<List<dynamic>>?> getRetailSales({
    int? page,
    int? perPage,
    String? search,
    String? sort,
    String? direction,
    List<String>? filters,
  }) async {
    try {
      final int limitedPerPage = (perPage ?? 10) > 100 ? 100 : (perPage ?? 10);
      
      final Map<String, dynamic> queryParams = {
        'page': page ?? 1,
        'per_page': limitedPerPage,
      };

      if (direction != null && direction.isNotEmpty) {
        queryParams['direction'] = direction;
      }

      if (filters != null && filters.isNotEmpty) {
        queryParams['filters'] = filters;
      }

      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }

      if (sort != null && sort.isNotEmpty) {
        queryParams['sort'] = sort;
      }

      if (kDebugMode) {
        print('📤 Retail Sales API Request:');
        print('   URL: /company/retail-sales');
        print('   Query Params: $queryParams');
      }
      
      final result = await RestApiService.instance.dio.get(
        '/company/retail-sales',
        queryParameters: queryParams,
        options: Options(
          listFormat: ListFormat.multiCompatible,
        ),
      );
      
      if (kDebugMode) {
        print('📥 Retail Sales API Response:');
        print('   Status Code: ${result.statusCode}');
      }

      final dynamic body = result.data;
      if (body is String) {
        final String trimmed = body.trimLeft();
        final bool looksJson = trimmed.startsWith('{') || trimmed.startsWith('[');
        if (!looksJson) {
          return BaseResponse<List<dynamic>>(
            data: [],
            message: 'Beklenmeyen yanıt formatı (HTML).',
            success: false,
          );
        }
      }

      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      final dynamic data = jsonMap['data'];
      if (data == null || (data is List && data.isEmpty)) {
        return BaseResponse<List<dynamic>>(
          data: [],
          message: jsonMap['message'] as String? ?? 'Perakende satışları başarıyla getirildi.',
          success: jsonMap['success'] as bool? ?? true,
          meta: null,
        );
      }

      return BaseResponse<List<dynamic>>.fromJson(
        jsonMap,
        (json) {
          if (json == null) return <dynamic>[];
          final List<dynamic> list = json is List ? json : [];
          return list;
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Perakende satışları alınırken hata: $e');
      }
      return BaseResponse<List<dynamic>>(
        data: [],
        message: 'Perakende satışları getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> getRetailSaleDetail(int saleId) async {
    try {
      if (kDebugMode) {
        print('📤 Retail Sale Detail API Request:');
        print('   URL: /company/retail-sales/$saleId');
      }

      final result = await RestApiService.instance.dio.get(
        '/company/retail-sales/$saleId',
      );

      if (kDebugMode) {
        print('📥 Retail Sale Detail API Response:');
        print('   Status Code: ${result.statusCode}');
      }

      final dynamic body = result.data;
      if (body is String) {
        final String trimmed = body.trimLeft();
        final bool looksJson = trimmed.startsWith('{') || trimmed.startsWith('[');
        if (!looksJson) {
          return BaseResponse<dynamic>(
            data: null,
            message: 'Beklenmeyen yanıt formatı (HTML).',
            success: false,
          );
        }
      }

      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      return BaseResponse<dynamic>.fromJson(
        jsonMap,
        (json) => json,
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Perakende satış detayı alınırken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Perakende satış detayı getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> createRetailSale(Map<String, dynamic> data) async {
    try {
      if (kDebugMode) {
        print('📤 Create Retail Sale API Request:');
        print('   URL: /company/retail-sales');
        print('   Data: $data');
      }

      final result = await RestApiService.instance.dio.post(
        '/company/retail-sales',
        data: data,
      );

      if (kDebugMode) {
        print('📥 Create Retail Sale API Response:');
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
        print('❌ Perakende satış oluşturulurken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Perakende satış oluşturulurken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> voidRetailSale(int saleId, {String? reason}) async {
    try {
      if (kDebugMode) {
        print('📤 Void Retail Sale API Request:');
        print('   URL: /company/retail-sales/$saleId/void');
        print('   Reason: $reason');
      }

      final result = await RestApiService.instance.dio.post(
        '/company/retail-sales/$saleId/void',
        data: {
          if (reason != null && reason.isNotEmpty) 'reason': reason,
        },
      );

      if (kDebugMode) {
        print('📥 Void Retail Sale API Response:');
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
        print('❌ Perakende satış iptal edilirken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Perakende satış iptal edilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> undoRetailSale(int saleId) async {
    try {
      if (kDebugMode) {
        print('📤 Undo Retail Sale API Request:');
        print('   URL: /company/retail-sales/$saleId/undo');
      }

      final result = await RestApiService.instance.dio.post(
        '/company/retail-sales/$saleId/undo',
      );

      if (kDebugMode) {
        print('📥 Undo Retail Sale API Response:');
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
        print('❌ Perakende satış geri alınırken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Perakende satış geri alınırken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> getPendingOrders() async {
    try {
      if (kDebugMode) {
        print('📤 Get Pending Orders API Request:');
        print('   URL: /company/retail-sales/pending-orders');
      }

      final result = await RestApiService.instance.dio.get(
        '/company/retail-sales/pending-orders',
      );

      if (kDebugMode) {
        print('📥 Get Pending Orders API Response:');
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
        print('❌ Bekleyen siparişler alınırken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Bekleyen siparişler getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> getDraftOrderForSlot(int slotNumber) async {
    try {
      if (kDebugMode) {
        print('📤 Get Draft Order for Slot API Request:');
        print('   URL: /company/retail-sales/slot/$slotNumber/draft-order');
      }

      final result = await RestApiService.instance.dio.get(
        '/company/retail-sales/slot/$slotNumber/draft-order',
      );

      if (kDebugMode) {
        print('📥 Get Draft Order for Slot API Response:');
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
        print('❌ Slot draft order alınırken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Slot draft order getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> updateDraftOrder(Map<String, dynamic> data) async {
    try {
      if (kDebugMode) {
        print('📤 Update Draft Order API Request:');
        print('   URL: /company/retail-sales/draft-order');
        print('   Data: $data');
      }

      final result = await RestApiService.instance.dio.put(
        '/company/retail-sales/draft-order',
        data: data,
      );

      if (kDebugMode) {
        print('📥 Update Draft Order API Response:');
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
        print('❌ Draft order güncellenirken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Draft order güncellenirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> getScaleWeight() async {
    try {
      if (kDebugMode) {
        print('📤 Get Scale Weight API Request:');
        print('   URL: /company/retail-sales/scale-weight');
      }

      final result = await RestApiService.instance.dio.get(
        '/company/retail-sales/scale-weight',
      );

      if (kDebugMode) {
        print('📥 Get Scale Weight API Response:');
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
        print('❌ Terazi ağırlığı alınırken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Terazi ağırlığı getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }
}

