import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:go_router/go_router.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:synclist/src/core/network/config.dart';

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
        final accessToken = await Config.storage.read(key: 'access_token');
        if (kDebugMode) {
          print('accessToken: ${accessToken != null ? '***' : 'null'}');
        }

        if (accessToken != null && accessToken.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $accessToken';
        } else {
          options.headers.remove('Authorization');
        }

        handler.next(options);
      },
      onResponse: (response, handler) {
        handler.next(response);
      },
      onError: (error, handler) async {
        if (error.response?.statusCode == 401) {
          // Access token süresi doldu veya geçersiz → direkt login'e yönlendir
          await Config.storage.delete(key: 'access_token');
          handler.next(error);
          try {
            final context = error.requestOptions.extra['context'];
            if (context != null) {
              GoRouter.of(context).go('/login');
            }
          } catch (_) {}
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
