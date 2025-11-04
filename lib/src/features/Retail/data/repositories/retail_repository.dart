import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:synclist/src/core/network/base_response.dart';
import 'package:synclist/src/core/network/rest_api_service.dart';
import 'package:synclist/src/features/Retail/data/models/list_retail_sales_model.dart';
import 'package:synclist/src/features/Retail/data/models/retail_sales_detail_model.dart';

abstract class IRetailRepository {
  Future<BaseResponse<List<ListRetailSalesModel>>?> getListRetailSales(
      String? direction, List<String>? filters, int page, int perPage, String search, String sort);
  Future<BaseResponse<RetailSalesDetailModel>> getRetailSalesDetail(int id);
}

class RetailRepository extends IRetailRepository {
  @override
  Future<BaseResponse<List<ListRetailSalesModel>>?> getListRetailSales(
      String? direction, List<String>? filters, int page, int perPage, String search, String sort) async {
    try {
      // Per_page maksimum 100 ile sınırlandır (API limiti)
      final int limitedPerPage = perPage > 100 ? 100 : perPage;
      
      // Build query parameters map - API dokümantasyonuna göre:
      // direction:asc/desc, filters[]:array,null, page:int,null, per_page:int,null, search:string,null, sort:string,null
      final Map<String, dynamic> queryParams = {
        'page': page,
        'per_page': limitedPerPage,
      };

      // Optional parameters - sadece null/empty değilse ekle
      if (direction != null && direction.isNotEmpty) {
        queryParams['direction'] = direction;
      }

      if (filters != null && filters.isNotEmpty) {
        queryParams['filters'] = filters; // ListFormat.multiCompatible ile filters[] formatında gönderilir
      }

      if (search.isNotEmpty) {
        queryParams['search'] = search;
      }

      if (sort.isNotEmpty) {
        queryParams['sort'] = sort;
      }

      if (kDebugMode) {
        print('📤 Retail Sales API Request:');
        print('   URL: /company/retail-sales');
        print('   Query Params: $queryParams');
        if (filters != null && filters.isNotEmpty) {
          print('   Filters: $filters');
        }
      }
      
      // ListFormat.multiCompatible ile filters[] formatını kullanır
      // API dokümantasyonuna göre: filters[]:array,null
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
        print('   Content-Type: ${result.headers.value('content-type')}');
      }

      // Handle non-JSON (e.g., HTML) responses gracefully
      final dynamic body = result.data;
      if (body is String) {
        final String trimmed = body.trimLeft();
        final bool looksJson = trimmed.startsWith('{') || trimmed.startsWith('[');
        if (!looksJson) {
          return BaseResponse<List<ListRetailSalesModel>>(
            data: null,
            message: 'Beklenmeyen yanıt formatı (HTML). Lütfen API yanıtını kontrol edin.',
            success: false,
          );
        }
      }

      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;

      return BaseResponse<List<ListRetailSalesModel>>.fromJson(
        jsonMap,
        (json) {
          final dynamic raw = json is String ? jsonDecode(json) : json;
          dynamic listDynamic = raw;

          // Handle different response formats
          if (raw is Map<String, dynamic>) {
            if (raw['data'] is List) {
              listDynamic = raw['data'];
            } else if (raw['items'] is List) {
              listDynamic = raw['items'];
            } else {
              // Fallback: take the first list value if present
              final firstList = raw.values.firstWhere(
                (v) => v is List,
                orElse: () => <dynamic>[],
              );
              listDynamic = firstList;
            }
          }

          final List<dynamic> list = (listDynamic as List?) ?? <dynamic>[];
          return list
              .map((e) => ListRetailSalesModel.fromJson(
                    e is String ? jsonDecode(e) as Map<String, dynamic> : e as Map<String, dynamic>,
                  ))
              .toList();
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('❌ Retail Sales API hatası: $e');
        if (e is DioException) {
          print('   Status Code: ${e.response?.statusCode}');
          print('   Response Data: ${e.response?.data}');
        }
      }
      // Hata durumunda boş liste döndür (null yerine)
      return BaseResponse<List<ListRetailSalesModel>>(
        data: [],
        message: 'Retail Sales verileri getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<RetailSalesDetailModel>> getRetailSalesDetail(int id) async {
    try {
      final result = await RestApiService.instance.dio.get('/company/retail-sales/$id');
      return BaseResponse<RetailSalesDetailModel>.fromJson(
          result.data, (json) => RetailSalesDetailModel.fromJson(json));
    } catch (e) {
      print(e);
      return BaseResponse<RetailSalesDetailModel>(
        data: null,
        message: 'Perakende satış detayı yüklenirken bir hata oluştu',
        success: false,
      );
    }
  }
}
