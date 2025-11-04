import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:synclist/src/core/network/base_response.dart';
import 'package:synclist/src/features/DailyReport/data/models/branch_model.dart';
import 'package:synclist/src/features/FastSale/data/models/list_active_eod_model.dart';
import 'package:synclist/src/features/FastSale/data/models/list_cash_boxes_model.dart';
import 'package:synclist/src/core/network/rest_api_service.dart';

abstract class IDailyReportRepository {
  Future<BaseResponse<List<BranchModel>>?> getBranches();
  Future<BaseResponse<List<ListCashBoxesModel>>?> getCashBoxes();
  Future<BaseResponse<List<ListActiveEodModel>>?> getActiveEodSessions();
  Future<BaseResponse<List<ListActiveEodModel>>?> getEodSessions({
    int? page,
    int? perPage,
    List<String>? filters,
    String? sort,
    String? direction,
  });
  Future<BaseResponse<ListActiveEodModel>?> getEodSessionDetail(int sessionId);
}

class DailyReportRepository implements IDailyReportRepository {
  @override
  Future<BaseResponse<List<BranchModel>>?> getBranches() async {
    try {
      final result = await RestApiService.instance.dio.get('/company/branches');
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      
      return BaseResponse<List<BranchModel>>.fromJson(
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
              .map((e) => BranchModel.fromJson(
                    e is String ? jsonDecode(e) as Map<String, dynamic> : e as Map<String, dynamic>,
                  ))
              .toList();
        },
      );
    } catch (e) {
      print('Error getting branches: $e');
      return null;
    }
  }

  @override
  Future<BaseResponse<List<ListCashBoxesModel>>?> getCashBoxes() async {
    try {
      final result = await RestApiService.instance.dio.get('/company/cash-boxes');
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      
      return BaseResponse<List<ListCashBoxesModel>>.fromJson(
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
              .map((e) => ListCashBoxesModel.fromJson(
                    e is String ? jsonDecode(e) as Map<String, dynamic> : e as Map<String, dynamic>,
                  ))
              .toList();
        },
      );
    } catch (e) {
      print('Error getting cash boxes: $e');
      return null;
    }
  }

  @override
  Future<BaseResponse<List<ListActiveEodModel>>?> getActiveEodSessions() async {
    try {
      print('📡 Repository: EOD sessions API çağrılıyor...');
      final result = await RestApiService.instance.dio.get('/company/eod-sessions/active');
      print('📡 Repository: API yanıtı alındı, status: ${result.statusCode}');
      
      final dynamic body = result.data;
      print('📡 Repository: Response body type: ${body.runtimeType}');
      
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      
      print('📡 Repository: JSON map oluşturuldu, success: ${jsonMap['success']}');
      
      final response = BaseResponse<List<ListActiveEodModel>>.fromJson(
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
          print('📡 Repository: ${list.length} EOD session parse ediliyor...');
          
          final parsedList = list
              .map((e) {
                try {
                  return ListActiveEodModel.fromJson(
                    e is String ? jsonDecode(e) as Map<String, dynamic> : e as Map<String, dynamic>,
                  );
                } catch (parseError) {
                  print('❌ Repository: Parse hatası: $parseError');
                  print('   Data: $e');
                  rethrow;
                }
              })
              .toList();
          
          print('📡 Repository: ${parsedList.length} EOD session başarıyla parse edildi');
          return parsedList;
        },
      );
      
      print('📡 Repository: BaseResponse oluşturuldu, data count: ${response.data?.length ?? 0}');
      return response;
    } catch (e, stackTrace) {
      print('❌ Repository: EOD sessions hatası: $e');
      print('   Stack trace: $stackTrace');
      return null;
    }
  }

  @override
  Future<BaseResponse<List<ListActiveEodModel>>?> getEodSessions({
    int? page,
    int? perPage,
    List<String>? filters,
    String? sort,
    String? direction,
  }) async {
    try {
      print('📡 Repository: EOD sessions list API çağrılıyor...');
      
      final Map<String, dynamic> queryParams = {};
      
      if (page != null) queryParams['page'] = page;
      if (perPage != null) queryParams['per_page'] = perPage;
      if (sort != null && sort.isNotEmpty) queryParams['sort'] = sort;
      if (direction != null && direction.isNotEmpty) queryParams['direction'] = direction;
      if (filters != null && filters.isNotEmpty) {
        queryParams['filters'] = filters;
      }
      
      print('📡 Repository: Query params: $queryParams');
      
      final result = await RestApiService.instance.dio.get(
        '/company/eod-sessions',
        queryParameters: queryParams,
        options: Options(
          listFormat: ListFormat.multiCompatible,
        ),
      );
      
      print('📡 Repository: API yanıtı alındı, status: ${result.statusCode}');
      
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      
      print('📡 Repository: JSON map oluşturuldu, success: ${jsonMap['success']}');
      
      final response = BaseResponse<List<ListActiveEodModel>>.fromJson(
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
          print('📡 Repository: ${list.length} EOD session parse ediliyor...');
          
          final parsedList = list
              .map((e) {
                try {
                  return ListActiveEodModel.fromJson(
                    e is String ? jsonDecode(e) as Map<String, dynamic> : e as Map<String, dynamic>,
                  );
                } catch (parseError) {
                  print('❌ Repository: Parse hatası: $parseError');
                  print('   Data: $e');
                  rethrow;
                }
              })
              .toList();
          
          print('📡 Repository: ${parsedList.length} EOD session başarıyla parse edildi');
          return parsedList;
        },
      );
      
      print('📡 Repository: BaseResponse oluşturuldu, data count: ${response.data?.length ?? 0}');
      return response;
    } catch (e, stackTrace) {
      print('❌ Repository: EOD sessions list hatası: $e');
      print('   Stack trace: $stackTrace');
      // Eğer endpoint yoksa, aktif sessions'ı döndür
      print('⚠️ Repository: EOD sessions list endpoint yok, aktif sessions kullanılıyor');
      return getActiveEodSessions();
    }
  }

  @override
  Future<BaseResponse<ListActiveEodModel>?> getEodSessionDetail(int sessionId) async {
    try {
      final result = await RestApiService.instance.dio.get('/company/eod-sessions/$sessionId');
      final dynamic body = result.data;
      final Map<String, dynamic> jsonMap =
          body is String ? jsonDecode(body) as Map<String, dynamic> : body as Map<String, dynamic>;
      
      return BaseResponse<ListActiveEodModel>.fromJson(
        jsonMap,
        (json) {
          final dynamic raw = json is String ? jsonDecode(json) : json;
          dynamic data = raw;
          if (raw is Map<String, dynamic>) {
            if (raw['data'] != null) {
              data = raw['data'];
            }
          }
          return ListActiveEodModel.fromJson(data as Map<String, dynamic>);
        },
      );
    } catch (e) {
      print('Error getting EOD session detail: $e');
      return null;
    }
  }
}

