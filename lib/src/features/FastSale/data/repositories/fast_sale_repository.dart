import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:synclist/src/core/network/base_response.dart';
import 'package:synclist/src/core/network/rest_api_service.dart';
import 'package:synclist/src/features/FastSale/data/models/close_eod_session_model.dart';
import 'package:synclist/src/features/FastSale/data/models/list_active_eod_model.dart';
import 'package:synclist/src/features/FastSale/data/models/list_cash_boxes_model.dart';
import 'package:synclist/src/features/FastSale/data/models/list_products_model.dart';

abstract class IFastSaleRepository {
  Future<BaseResponse<List<ListProductsModel>>?> getListProducts(
      String? direction, List<String>? listIds, int page, int perPage, String search, String sort);
  Future<BaseResponse<ListProductsModel>?> createProduct(Map<String, dynamic> data);
  Future<dynamic> createProductWithParams({
    required String name,
    required String barcode,
    required double retailSellingPrice,
    required String retailCurrency,
    required String taxRate,
    required String unitCode,
    required String type,
    required int quantity,
    required List<int> categoryIds,
  });
  Future<BaseResponse<List<ListCashBoxesModel>>?> getListCashBoxes();
  Future<BaseResponse<List<ListActiveEodModel>>?> getListActiveEod();
  Future<bool> openEod(int cashBoxId, String sessionDate, double openingBalance, String notesOpening);
  Future<BaseResponse<CloseEodSessionModel>?> getCloseEodSession(int eodSessionId, String notesClosing, double actualClosingBalance);
}

class FastSaleRepository extends IFastSaleRepository {
  @override
  Future<BaseResponse<List<ListProductsModel>>?> getListProducts(
      String? direction, List<String>? filters, int page, int perPage, String search, String sort) async {
    try {
      final result = await RestApiService.instance.dio.get(
        '/company/products',
        queryParameters: {
          'page': page,
          'per_page': perPage,
          'search': search,
        },
      );
      // Handle non-JSON (e.g., HTML) responses gracefully
      final dynamic body = result.data;
      if (body is String) {
        final String trimmed = body.trimLeft();
        final bool looksJson = trimmed.startsWith('{') || trimmed.startsWith('[');
        if (!looksJson) {
          return BaseResponse<List<ListProductsModel>>(
            data: null,
            message: 'Beklenmeyen yanıt formatı (HTML). Lütfen API yanıtını kontrol edin.',
            success: false,
          );
        }
      }

      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      return BaseResponse<List<ListProductsModel>>.fromJson(
        jsonMap,
        (json) {
          final dynamic raw = json is String ? jsonDecode(json) : json;
          dynamic listDynamic = raw;
          if (raw is Map<String, dynamic>) {
            if (raw['data'] is List) {
              listDynamic = raw['data'];
            } else if (raw['items'] is List) {
              listDynamic = raw['items'];
            } else {
              final firstList = raw.values.firstWhere(
                (v) => v is List,
                orElse: () => <dynamic>[],
              );
              listDynamic = firstList;
            }
          }
          final List<dynamic> list = (listDynamic as List?) ?? <dynamic>[];
          return list
              .map((e) => ListProductsModel.fromJson(
                    e is String ? jsonDecode(e) as Map<String, dynamic> : e as Map<String, dynamic>,
                  ))
              .toList();
        },
      );
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<BaseResponse<ListProductsModel>?> createProduct(Map<String, dynamic> data) async {
    try {
      final result = await RestApiService.instance.dio.post(
        '/company/products',
        data: data,
        options: Options(headers: {'Accept': 'application/json'}),
      );
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      return BaseResponse<ListProductsModel>.fromJson(
        jsonMap,
        (json) => ListProductsModel.fromJson(json as Map<String, dynamic>),
      );
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<dynamic> createProductWithParams({
    required String name,
    required String barcode,
    required double retailSellingPrice,
    required String retailCurrency,
    required String taxRate,
    required String unitCode,
    required String type,
    required int quantity,
    required List<int> categoryIds,
  }) async {
    try {
      final payload = <String, dynamic>{
        'name': name,
        'sku': '',
        'barcode': barcode,
        'is_weighted': false,
        'type': type, // tracked | untracked
        'is_active': true,
        'account_buying_price': 0,
        'account_selling_price': 0,
        'account_tax_rate': taxRate,
        'account_currency': retailCurrency,
        'retail_buying_price': retailSellingPrice,
        'retail_selling_price': retailSellingPrice,
        'retail_tax_rate': taxRate,
        'retail_currency': retailCurrency, // TRY | USD | EUR | GBP
        'unit_code': unitCode, // e.g. C62
        'description': null,
        'gtip_code': null,
        'shelf_number': null,
        'origin': null,
        'critical_stock_level': 0,
        'quantity': quantity.toString(),
        'category_ids': [1, 3],
        'variations': <dynamic>[],
      };
      final result = await RestApiService.instance.dio.post(
        '/company/products',
        data: payload,
        options: Options(
          headers: {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
            'X-Requested-With': 'XMLHttpRequest',
          },
          followRedirects: false,
          validateStatus: (status) => status != null && status < 400,
        ),
      );
      return result.data;
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<BaseResponse<List<ListCashBoxesModel>>?> getListCashBoxes() async {
    final result = await RestApiService.instance.dio.get('/company/cash-boxes');
    try {
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      return BaseResponse<List<ListCashBoxesModel>>.fromJson(
        jsonMap,
        (json) {
          final dynamic raw = json is String ? jsonDecode(json) : json;
          dynamic listDynamic = raw;
          // Some endpoints may wrap list data inside an object like { data: [...] }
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
              .map((e) => ListCashBoxesModel.fromJson(
                    e is String ? jsonDecode(e) as Map<String, dynamic> : e as Map<String, dynamic>,
                  ))
              .toList();
        },
      );
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<BaseResponse<List<ListActiveEodModel>>?> getListActiveEod() async {
    final result = await RestApiService.instance.dio.get('/company/eod-sessions/active');
    try {
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      return BaseResponse<List<ListActiveEodModel>>.fromJson(
        jsonMap,
        (json) {
          final dynamic raw = json is String ? jsonDecode(json) : json;
          dynamic listDynamic = raw;
          if (raw is Map<String, dynamic>) {
            if (raw['data'] is List) {
              listDynamic = raw['data'];
            }
          }
          final List<dynamic> list = (listDynamic as List?) ?? <dynamic>[];
          return list
              .map((e) => ListActiveEodModel.fromJson(
                    e is String ? jsonDecode(e) as Map<String, dynamic> : e as Map<String, dynamic>,
                  ))
              .toList();
        },
      );
    } catch (e) {
      print(e);
      return null;
    }
  }

  @override
  Future<bool> openEod(int cashBoxId, String sessionDate, double openingBalance, String notesOpening) async {
    final result = await RestApiService.instance.dio.post('/company/eod-sessions', data: {
      'cash_box_id': cashBoxId,
      'session_date': sessionDate,
      'opening_balance': openingBalance,
      'notes_opening': notesOpening,
    });
    if (result.statusCode == 200) {
      return true;
    }
    return false;
  }

  @override
  Future<BaseResponse<CloseEodSessionModel>?> getCloseEodSession(int eodSessionId, String notesClosing, double actualClosingBalance) async {
    final result = await RestApiService.instance.dio.post('/company/eod-sessions/$eodSessionId/close',
        data: {"actual_closing_balance": actualClosingBalance, "notes_closing": notesClosing});
    return BaseResponse<CloseEodSessionModel>.fromJson(result.data, (json) => CloseEodSessionModel.fromJson(json));
  }
}
