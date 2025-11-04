import 'package:synclist/src/core/network/rest_api_service.dart';

class QrLoginRepository {
  final RestApiService _apiService = RestApiService.instance;

  /// QR Login Token'ı doğrular ve web cihaz bilgisini döner
  Future<Map<String, dynamic>?> verifyQrLoginToken({
    required String token,
    required String deviceName,
    required String os,
    required String appVersion,
  }) async {
    try {
      final response = await _apiService.dio.post(
        '/qr-login/verify',
        data: {
          'token': token,
          'device_info': {
            'device_name': deviceName,
            'os': os,
            'app_version': appVersion,
          },
        },
      );

      print('QR Login Verify Response Status: ${response.statusCode}');
      print('QR Login Verify Response Data: ${response.data}');
      
      if (response.statusCode == 200) {
        return response.data;
      }
      return null;
    } catch (e) {
      print('Error verifying QR login token: $e');
      return null;
    }
  }

  /// QR Login'i onaylar
  Future<Map<String, dynamic>?> approveQrLogin({required String token}) async {
    try {
      final response = await _apiService.dio.post(
        '/qr-login/approve',
        data: {
          'token': token,
        },
      );

      print('QR Login Approve Response Status: ${response.statusCode}');
      print('QR Login Approve Response Data: ${response.data}');
      
      if (response.statusCode == 200) {
        return response.data;
      } else {
        // 404 veya başka bir hata durumunda response'u döndür
        return response.data;
      }
    } catch (e) {
      print('Error approving QR login: $e');
      return null;
    }
  }

  /// QR Login'i reddeder
  Future<Map<String, dynamic>?> rejectQrLogin({required String token}) async {
    try {
      final response = await _apiService.dio.post(
        '/qr-login/reject',
        data: {
          'token': token,
        },
      );

      print('QR Login Reject Response Status: ${response.statusCode}');
      print('QR Login Reject Response Data: ${response.data}');
      
      if (response.statusCode == 200) {
        return response.data;
      } else {
        // 404 veya başka bir hata durumunda response'u döndür
        return response.data;
      }
    } catch (e) {
      print('Error rejecting QR login: $e');
      return null;
    }
  }
}

