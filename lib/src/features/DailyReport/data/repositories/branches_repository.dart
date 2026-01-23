import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:synclist/src/core/network/base_response.dart';
import 'package:synclist/src/core/network/rest_api_service.dart';

abstract class IBranchesRepository {
  Future<BaseResponse<List<dynamic>>?> getBranches();
  
  Future<BaseResponse<dynamic>?> getBranchDetail(int branchId);
}

class BranchesRepository extends IBranchesRepository {
  @override
  Future<BaseResponse<List<dynamic>>?> getBranches() async {
    try {
      if (kDebugMode) {
        print('📤 Branches API Request:');
        print('   URL: /company/branches');
      }

      final result = await RestApiService.instance.dio.get(
        '/company/branches',
      );

      if (kDebugMode) {
        print('📥 Branches API Response:');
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
          message: jsonMap['message'] as String? ?? 'Şubeler başarıyla getirildi.',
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
        print('❌ Şubeler alınırken hata: $e');
      }
      return BaseResponse<List<dynamic>>(
        data: [],
        message: 'Şubeler getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> getBranchDetail(int branchId) async {
    try {
      if (kDebugMode) {
        print('📤 Branch Detail API Request:');
        print('   URL: /company/branches/$branchId');
      }

      final result = await RestApiService.instance.dio.get(
        '/company/branches/$branchId',
      );

      if (kDebugMode) {
        print('📥 Branch Detail API Response:');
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
        print('❌ Şube detayı alınırken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Şube detayı getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }
}

