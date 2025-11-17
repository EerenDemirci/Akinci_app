import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:go_router/go_router.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:synclist/src/core/services/navigaton_services.dart';
import 'package:synclist/src/features/Auth/data/service/service.dart';

class RestApiService {
  static final RestApiService _instance = RestApiService._internal();

  RestApiService._internal();

  static RestApiService get instance => _instance;

  late final Dio dio;

  Future<void> init() async {
    String baseUrl = dotenv.get('API_URL');

    dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      sendTimeout: const Duration(seconds: 60),
      listFormat: ListFormat.multiCompatible, // List parametrelerini filters[]=value1&filters[]=value2 formatında gönder
      validateStatus: (status) {
        return status! < 500;
      },
    ));

    // Retry interceptor
    dio.interceptors.add(
      InterceptorsWrapper(
        onError: (error, handler) async {
          // Eğer skipRetry flag'i varsa, retry mekanizmasını atla
          if (error.requestOptions.extra['skipRetry'] == true) {
            if (kDebugMode) {
              print('⚠️ skipRetry flag set, skipping retry mechanism');
            }
            return handler.next(error);
          }
          
          // Sadece timeout ve connection hataları için retry yap
          // 500 hataları server hatalarıdır, retry yapmak mantıklı değil
          final shouldRetry = error.type == DioExceptionType.connectionTimeout ||
              error.type == DioExceptionType.receiveTimeout ||
              error.type == DioExceptionType.sendTimeout ||
              error.type == DioExceptionType.connectionError;
          
          if (shouldRetry) {
            // Retry logic
            final options = error.requestOptions;
            final retryCount = options.extra['retryCount'] ?? 0;
            if (retryCount < 3) {
              if (kDebugMode) {
                print('🔄 Retrying request (attempt ${retryCount + 1}/3)');
              }
              options.extra['retryCount'] = retryCount + 1;
              await Future.delayed(Duration(seconds: (2 * (retryCount + 1)).toInt()));
              try {
                // QueryParameters'ı orijinal haliyle kullan - Dio BaseOptions'daki listFormat'ı kullanacak
                // Eğer queryParameters null veya boşsa, yeni bir Map oluştur
                final queryParams = options.queryParameters.isNotEmpty 
                    ? Map<String, dynamic>.from(options.queryParameters)
                    : <String, dynamic>{};
                
                final response = await dio.request(
                  options.path,
                  options: Options(
                    method: options.method,
                    headers: options.headers,
                    extra: options.extra,
                    listFormat: ListFormat.multiCompatible, // Retry'da da ListFormat'i koru
                    // BaseOptions'daki listFormat ayarını override et
                  ),
                  data: options.data,
                  queryParameters: queryParams,
                );
                return handler.resolve(response);
              } catch (e) {
                if (kDebugMode) {
                  print('❌ Retry failed: $e');
                }
                return handler.next(error);
              }
            } else {
              if (kDebugMode) {
                print('❌ Max retries reached (3), giving up');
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
        final accessToken = await Config.storage.read(key: 'access_token');
        
        // Accept header'ını ekle - API JSON bekliyor
        options.headers['Accept'] = 'application/json';

        if (accessToken != null && accessToken.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $accessToken';
          if (kDebugMode) {
            print('✅ Authorization header eklendi: Bearer ${accessToken.substring(0, accessToken.length > 10 ? 10 : accessToken.length)}...');
          }
        } else {
          options.headers.remove('Authorization');
          if (kDebugMode) {
            print('⚠️ Access token bulunamadı - Authorization header gönderilmedi');
          }
        }

        handler.next(options);
      },
      onResponse: (response, handler) {
        // HTML yanıt kontrolü
        final contentType = response.headers.value('content-type');
        if (contentType != null && contentType.contains('text/html')) {
          if (kDebugMode) {
            print('⚠️ HTML yanıt alındı!');
            print('   URL: ${response.requestOptions.uri}');
            print('   Method: ${response.requestOptions.method}');
            print('   Content-Type: $contentType');
            print('   Status Code: ${response.statusCode}');
            print('   Query Parameters: ${response.requestOptions.queryParameters}');
            print('   Response Body (first 200 chars): ${response.data.toString().length > 200 ? response.data.toString().substring(0, 200) : response.data}');
          }
          // HTML yanıtı JSON hatasına dönüştür
          final error = DioException(
            requestOptions: response.requestOptions,
            response: response,
            type: DioExceptionType.badResponse,
            error: 'Sunucudan HTML yanıtı alındı. API endpoint\'i kontrol edin. Status: ${response.statusCode}',
          );
          return handler.reject(error);
        }
        handler.next(response);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          // Refresh API'si ise sonsuz döngüye girmemek için direkt login'e yönlendir
          if (error.requestOptions.path == '/auth/refresh') {
            await Config.storage.delete(key: 'access_token');
            handler.next(error);
            // Global navigator key ile login'e yönlendir
            try {
              final context = NavigationService().navigatorKey.currentContext;
              if (context != null) {
                GoRouter.of(context).go('/login');
              }
            } catch (_) {}
            return;
          }
          
          // Access token süresi doldu veya geçersiz → önce refresh dene
          final authService = AuthService();
          final refreshSuccess = await authService.refreshToken();
          
          if (refreshSuccess) {
            // Refresh başarılı → orijinal isteği yeni token ile tekrar dene
            final options = error.requestOptions;
            
            // Yeni token'ı header'a ekle
            final newToken = await Config.storage.read(key: 'access_token');
            if (newToken != null) {
              options.headers['Authorization'] = 'Bearer $newToken';
            }
            
            // Orijinal isteği tekrar dene
            try {
              final response = await dio.fetch(options);
              return handler.resolve(response);
            } catch (e) {
              // Tekrar deneme de başarısız oldu → login'e yönlendir
              await Config.storage.delete(key: 'access_token');
              handler.next(error);
              // Global navigator key ile login'e yönlendir
              try {
                final context = NavigationService().navigatorKey.currentContext;
                if (context != null) {
                  GoRouter.of(context).go('/login');
                }
              } catch (_) {}
            }
          } else {
            // Refresh başarısız → token'ı sil ve login'e yönlendir
            await Config.storage.delete(key: 'access_token');
            handler.next(error);
            // Global navigator key ile login'e yönlendir
            try {
              final context = NavigationService().navigatorKey.currentContext;
              if (context != null) {
                GoRouter.of(context).go('/login');
              }
            } catch (_) {}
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
