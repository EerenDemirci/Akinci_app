import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:synclist/src/core/network/base_response.dart';
import 'package:synclist/src/core/network/rest_api_service.dart';

abstract class IUtilsRepository {
  Future<BaseResponse<dynamic>?> getCurrentExchangeRates({String? date});
  
  Future<BaseResponse<dynamic>?> getAvailableCurrencies({String? date});
  
  Future<BaseResponse<dynamic>?> getCurrencyRate(String currencyCode, {String? date});
  
  Future<BaseResponse<dynamic>?> convertCurrency({
    required String fromCurrency,
    required String toCurrency,
    required double amount,
    String? date,
  });
}

class UtilsRepository extends IUtilsRepository {
  @override
  Future<BaseResponse<dynamic>?> getCurrentExchangeRates({String? date}) async {
    try {
      final Map<String, dynamic> queryParams = {};
      if (date != null && date.isNotEmpty) {
        queryParams['date'] = date;
      }

      if (kDebugMode) {
        print('📤 Get Current Exchange Rates API Request:');
        print('   URL: /utils/exchange-rates/current');
        print('   Query Params: $queryParams');
      }

      final result = await RestApiService.instance.dio.get(
        '/utils/exchange-rates/current',
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );

      if (kDebugMode) {
        print('📥 Get Current Exchange Rates API Response:');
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
        print('❌ Döviz kurları alınırken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Döviz kurları getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> getAvailableCurrencies({String? date}) async {
    try {
      final Map<String, dynamic> queryParams = {};
      if (date != null && date.isNotEmpty) {
        queryParams['date'] = date;
      }

      if (kDebugMode) {
        print('📤 Get Available Currencies API Request:');
        print('   URL: /utils/exchange-rates/currencies');
        print('   Query Params: $queryParams');
      }

      final result = await RestApiService.instance.dio.get(
        '/utils/exchange-rates/currencies',
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );

      if (kDebugMode) {
        print('📥 Get Available Currencies API Response:');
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
        print('❌ Mevcut para birimleri alınırken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Mevcut para birimleri getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> getCurrencyRate(String currencyCode, {String? date}) async {
    try {
      final Map<String, dynamic> queryParams = {};
      if (date != null && date.isNotEmpty) {
        queryParams['date'] = date;
      }

      if (kDebugMode) {
        print('📤 Get Currency Rate API Request:');
        print('   URL: /utils/exchange-rates/$currencyCode');
        print('   Query Params: $queryParams');
      }

      final result = await RestApiService.instance.dio.get(
        '/utils/exchange-rates/$currencyCode',
        queryParameters: queryParams.isNotEmpty ? queryParams : null,
      );

      if (kDebugMode) {
        print('📥 Get Currency Rate API Response:');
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
        print('❌ Döviz kuru alınırken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Döviz kuru getirilirken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }

  @override
  Future<BaseResponse<dynamic>?> convertCurrency({
    required String fromCurrency,
    required String toCurrency,
    required double amount,
    String? date,
  }) async {
    try {
      if (kDebugMode) {
        print('📤 Convert Currency API Request:');
        print('   URL: /utils/exchange-rates/convert');
        print('   From: $fromCurrency, To: $toCurrency, Amount: $amount');
      }

      final result = await RestApiService.instance.dio.post(
        '/utils/exchange-rates/convert',
        data: {
          'from_currency': fromCurrency,
          'to_currency': toCurrency,
          'amount': amount,
          if (date != null && date.isNotEmpty) 'date': date,
        },
      );

      if (kDebugMode) {
        print('📥 Convert Currency API Response:');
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
        print('❌ Para birimi çevrimi yapılırken hata: $e');
      }
      return BaseResponse<dynamic>(
        data: null,
        message: 'Para birimi çevrimi yapılırken bir hata oluştu: ${e.toString()}',
        success: false,
      );
    }
  }
}

