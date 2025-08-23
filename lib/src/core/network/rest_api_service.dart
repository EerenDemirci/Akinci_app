import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:jwt_decode/jwt_decode.dart';

class RestApiService {
  static final RestApiService _instance = RestApiService._internal();

  RestApiService._internal();

  static RestApiService get instance => _instance;

  late final Dio dio;
  String baseUrl = 'api base url giriniz';

  Future<void> init() async {
    dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      sendTimeout: const Duration(seconds: 60),
      validateStatus: (status) {
        return status! < 500;
      },
    ));

    // Retry interceptor
    dio.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) async {
          if (error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.receiveTimeout ||
              error.type == DioExceptionType.sendTimeout ||
              error.response?.statusCode == 500) {
            // Retry logic
            final options = error.requestOptions;
            final retryCount = options.extra['retryCount'] ?? 0;
            if (retryCount < 3) {
              options.extra['retryCount'] = retryCount + 1;
              await Future.delayed(Duration(seconds: (2 * (retryCount + 1)).toInt()));
              try {
                final response = await dio.request(
                  options.path,
                  options: Options(
                    method: options.method,
                    headers: options.headers,
                  ),
                  data: options.data,
                  queryParameters: options.queryParameters,
                );
                return handler.resolve(response);
              } catch (e) {
                return handler.next(error);
              }
            }
          }
          return handler.next(error);
        },
      ),
    );

    // LogInterceptor ile tüm istekleri ve yanıtları terminalde görme
    dio.interceptors.add(PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90,
        enabled: kDebugMode,
        filter: (options, args) {
          // don't print requests with uris containing '/posts'
          if (options.path.contains('/posts')) {
            return false;
          }
          // don't print responses with unit8 list data
          return !args.isResponse || !args.hasUint8ListData;
        }));
    // Interceptors for handling token and redirection
    dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        await TokenManager.refreshTokenIfNecessary(); // Token kontrolü ve yenileme

        final prefs = await SharedPreferences.getInstance();
        final accessToken = prefs.getString('access_token');

        // Access token varsa istek başlığına ekle
        if (accessToken != null) {
          options.headers['Authorization'] = 'Bearer $accessToken';
        }

        handler.next(options);
      },
      onResponse: (response, handler) {
        handler.next(response);
      },
      onError: (error, handler) async {
        SharedPreferences prefs = await SharedPreferences.getInstance();

        bool? isRefreshed;
        if (error.response?.statusCode == 401) {
          // Access token süresi dolmuş, yenilemeyi deneyelim
          if (error.response?.data['message']["system"][0] == 'Refresh token süresi doldu veya geçersiz.') {
            await prefs.remove('refresh_token');
            await prefs.remove('access_token');
            handler.next(error);
            GoRouter.of(error.requestOptions.extra['context']).go('/login');
          } else {
            isRefreshed = await _refreshToken();
            if (isRefreshed) {
              // Token yenilendiyse isteği yeniden dene
              final retryResponse = await dio.request(
                error.requestOptions.path,
                options: Options(
                  method: error.requestOptions.method,
                  headers: error.requestOptions.headers,
                ),
                data: error.requestOptions.data,
                queryParameters: error.requestOptions.queryParameters,
              );
              handler.resolve(retryResponse);
            } else {
              // Refresh token süresi de dolduysa login sayfasına yönlendir
              handler.next(error); // Hatayı ilet
            }
          }
        } else if (error.response?.statusCode == 500) {
          // 500 hatası için özel işlem
          print('Server error: ${error.response?.data}');
          handler.next(error);
        } else {
          handler.next(error);
        }
      },
    ));
  }
}

Future<bool> _refreshToken() async {
  Dio dio = Dio();
  String baseUrl = 'api base url giriniz';
  try {
    final prefs = await SharedPreferences.getInstance();
    final refreshToken = prefs.getString('refresh_token');

    if (refreshToken == null) {
      print('Refresh token bulunamadı.');
      return false; // Kullanıcı giriş yapmamış veya refresh token mevcut değil.
    }

    final response = await dio.post(
      '$baseUrl/refresh/token/',
      options: Options(
        headers: {'Authorization': 'Bearer $refreshToken', 'Cookie': 'refresh_token=$refreshToken'},
      ),
    );

    if (response.statusCode == 200 && response.data['success'] == true) {
      final newAccessToken = response.data['data']['access_token'];
      final newRefreshToken = response.data['data']['refresh_token']; // Yeni refresh token dönerse.

      // Yeni tokenları kaydet.
      await prefs.setString('access_token', newAccessToken);
      if (newRefreshToken != null) {
        await prefs.setString('refresh_token', newRefreshToken);
      }

      return true;
    } else if (response.statusCode == 401) {
      // Refresh token süresi dolmuş.
      print('Refresh token süresi dolmuş. Kullanıcıyı yeniden giriş yapmaya yönlendir.');
      await prefs.remove('access_token');
      await prefs.remove('refresh_token');
      // Burada kullanıcıyı login ekranına yönlendirebilirsiniz.
    }
  } catch (e) {
    print('Refresh token error: $e');
  }

  return false;
}

class TokenManager {
  static const int _refreshThreshold = 180; // 1 dakika

  /// Token'i expire olmadan yenile
  static Future<void> refreshTokenIfNecessary() async {
    final prefs = await SharedPreferences.getInstance();
    final accessToken = prefs.getString('access_token');

    if (accessToken == null) {
      print('Access token bulunamadı. Yenileme işlemi yapılamaz.');
      return;
    }

    try {
      // Token'in payload'ını decode et
      Map<String, dynamic> payload = Jwt.parseJwt(accessToken);
      int exp = payload['exp'];

      // Şu anki zamanı al
      int currentTime = DateTime.now().millisecondsSinceEpoch ~/ 1000;

      // Sürenin dolmasına ne kadar kaldığını hesapla
      int timeLeft = exp - currentTime;

      if (timeLeft <= _refreshThreshold) {
        print('Token süresi dolmadan yenileniyor...');
        await _refreshToken();
      } else {
        print('Token henüz yenileme gerektirmiyor. Kalan süre: $timeLeft saniye');
      }
    } catch (e) {
      print('Token decoding error: $e');
      // Hata durumunda token yenile
      await _refreshToken();
    }
  }
}
