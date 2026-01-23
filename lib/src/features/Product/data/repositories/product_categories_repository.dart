import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:synclist/src/core/network/base_response.dart';
import 'package:synclist/src/core/network/rest_api_service.dart';

abstract class IProductCategoriesRepository {
  Future<BaseResponse<List<dynamic>>?> getProductCategories({
    int? page,
    int? perPage,
    String? search,
    String? sort,
    String? direction,
    List<String>? filters,
  });
  
  Future<BaseResponse<dynamic>?> getProductCategoryDetail(int categoryId);
  
  Future<BaseResponse<dynamic>?> createProductCategory(Map<String, dynamic> data);
  
  Future<BaseResponse<dynamic>?> updateProductCategory(int categoryId, Map<String, dynamic> data);
  
  Future<BaseResponse<dynamic>?> deleteProductCategory(int categoryId);
}

class ProductCategoriesRepository extends IProductCategoriesRepository {
  @override
  Future<BaseResponse<List<dynamic>>?> getProductCategories({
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
        print('📤 Product Categories API Request:');
        print('   URL: /company/product-categories');
        print('   Query Params: $queryParams');
      }
      
      final result = await RestApiService.instance.dio.get(
        '/company/product-categories',
        queryParameters: queryParams,
        options: Options(
          listFormat: ListFormat.multiCompatible,
        ),
      );
      
      if (kDebugMode) {
        print('📥 Product Categories API Response:');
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
          message: jsonMap['message'] as String? ?? 'Ürün kategorileri başarıyla getirildi.',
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
        print('❌ Ürün kategorileri alınırken hata: $e');
      }
      return BaseResponse<List<dynamic>>(
        data: [],
        message: 'Ürün kategorileri getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> getProductCategoryDetail(int categoryId) async {
    try {
      if (kDebugMode) {
        print('📤 Product Category Detail API Request:');
        print('   URL: /company/product-categories/$categoryId');
      }

      final result = await RestApiService.instance.dio.get(
        '/company/product-categories/$categoryId',
      );

      if (kDebugMode) {
        print('📥 Product Category Detail API Response:');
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
        print('❌ Ürün kategori detayı alınırken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Ürün kategori detayı getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> createProductCategory(Map<String, dynamic> data) async {
    try {
      if (kDebugMode) {
        print('📤 Create Product Category API Request:');
        print('   URL: /company/product-categories');
        print('   Data: $data');
      }

      final result = await RestApiService.instance.dio.post(
        '/company/product-categories',
        data: data,
      );

      if (kDebugMode) {
        print('📥 Create Product Category API Response:');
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
        print('❌ Ürün kategori oluşturulurken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Ürün kategori oluşturulurken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> updateProductCategory(int categoryId, Map<String, dynamic> data) async {
    try {
      if (kDebugMode) {
        print('📤 Update Product Category API Request:');
        print('   URL: /company/product-categories/$categoryId');
        print('   Data: $data');
      }

      final result = await RestApiService.instance.dio.put(
        '/company/product-categories/$categoryId',
        data: data,
      );

      if (kDebugMode) {
        print('📥 Update Product Category API Response:');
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
        print('❌ Ürün kategori güncellenirken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Ürün kategori güncellenirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> deleteProductCategory(int categoryId) async {
    try {
      if (kDebugMode) {
        print('📤 Delete Product Category API Request:');
        print('   URL: /company/product-categories/$categoryId');
      }

      final result = await RestApiService.instance.dio.delete(
        '/company/product-categories/$categoryId',
      );

      if (kDebugMode) {
        print('📥 Delete Product Category API Response:');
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
        print('❌ Ürün kategori silinirken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Ürün kategori silinirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }
}

