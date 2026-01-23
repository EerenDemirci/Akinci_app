// import 'package:synclist/src/core/helpers/crashlytic_helper.dart'; // Firebase devre dışı
import 'package:synclist/src/core/services/navigaton_services.dart';
import 'package:synclist/src/features/Auth/data/service/service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:gql/ast.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import 'dart:async';

import '../models/extensions_model.dart';

class Config {
  static final storage = FlutterSecureStorage(
      aOptions: AndroidOptions(
    keyCipherAlgorithm: KeyCipherAlgorithm.RSA_ECB_OAEPwithSHA_256andMGF1Padding,
    storageCipherAlgorithm: StorageCipherAlgorithm.AES_GCM_NoPadding,
  ));

  static String wsUrl = dotenv.env['WS_URL'] ?? '';
  static String apiUrl = dotenv.env['API_URL'] ?? '';
  static String fileUrl = dotenv.env['FILE_URL'] ?? '';
  static String appVersion = '';
  static double appBuildNumber = 0;

  static GraphQLClient get client => clientNotifier.value;

  static ValueNotifier<GraphQLClient> clientNotifier = ValueNotifier(GraphQLClient(
    defaultPolicies: DefaultPolicies(
      query: Policies(
        fetch: FetchPolicy.noCache,
      ),
      subscribe: Policies(
        fetch: FetchPolicy.noCache,
        error: ErrorPolicy.all,
        cacheReread: CacheRereadPolicy.ignoreAll,
      ),
      mutate: Policies(
        fetch: FetchPolicy.noCache,
      ),
    ),
    cache: GraphQLCache(partialDataPolicy: PartialDataCachePolicy.reject),
    link: Link.split(
        (request) => request.isSubscription,
        WebSocketLink(wsUrl,
            config: SocketClientConfig(
              initialPayload: () async {
                final token = await storage.read(key: 'access_token');
                final language = await storage.read(key: 'accept-language');
                return {
                  'headers': {
                    'authorization': token != null ? 'Bearer $token' : '',
                    'accept-language': language ?? 'en',
                  }
                };
              },
              autoReconnect: true,
              onConnectionLost: (code, reason) {
                debugPrint('Connection lost: $code, reason: $reason');
                // Firebase devre dışı - CrashlyticsHelper kullanılamıyor
                // try {
                //   CrashlyticsHelper.logError(
                //     'Connection lost: $code, reason: $reason',
                //     null,
                //   );
                // } catch (e) {
                //   debugPrint('CrashlyticsHelper error: $e');
                // }
                return null;
              },
            ),
            subProtocol: GraphQLProtocol.graphqlTransportWs),
        HttpLink(
          apiUrl.endsWith('/graphql') ? apiUrl : '$apiUrl/graphql',
          defaultHeaders: {
            'Accept': 'application/json',
            'Content-Type': 'application/json',
          },
        )),
  ));

  static Future<void> initializeClient() async {
    final token = await storage.read(key: 'access_token');

    if (token != null) {
      setClient(token);
    }
  }

  static void setClient(String? token) async {
    final language = await storage.read(key: 'accept-language');
    final wsLink = WebSocketLink(
      wsUrl,
      config: SocketClientConfig(
        autoReconnect: true,
        inactivityTimeout: Duration(minutes: 10),
        initialPayload: token == null
            ? null
            : () async {
                final language = await storage.read(key: 'accept-language');
                return {
                  'headers': {
                    'authorization': 'Bearer $token',
                    'accept-language': language ?? 'en',
                  }
                };
              },
        onConnectionLost: (code, reason) {
          debugPrint('Connection lost: $code, reason: $reason');
          // Firebase devre dışı - CrashlyticsHelper kullanılamıyor
          // try {
          //   CrashlyticsHelper.logError(
          //     'Connection lost: $code, reason: $reason',
          //     null,
          //   );
          // } catch (e) {
          //   debugPrint('CrashlyticsHelper error: $e');
          // }
          return null;
        },
      ),
      subProtocol: GraphQLProtocol.graphqlTransportWs,
    );
    final AuthLink? authLink = token == null
        ? null
        : AuthLink(
            headerKey: 'authorization',
            getToken: () async => 'Bearer $token',
          );
    final graphqlUrl = apiUrl.endsWith('/graphql') ? apiUrl : '$apiUrl/graphql';
    final httpLink = HttpLink(
      graphqlUrl,
      defaultHeaders: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'accept-language': language ?? 'en',
      },
    );

    // Response logging link
    final responseLogLink = Link.function((request, [forward]) {
      return forward!(request).handleError((error) {
        if (error is ResponseFormatException) {
          debugPrint('⚠️ GraphQL Response Format Exception');
          debugPrint('   Original Exception: ${error.originalException}');
          if (error.originalException is FormatException) {
            final formatException = error.originalException as FormatException;
            debugPrint('   Format Exception: ${formatException.message}');
            debugPrint('   Offset: ${formatException.offset}');
          }
        }
        throw error;
      });
    });

    final timeoutLink = Link.function((request, [forward]) {
      return forward!(request).timeout(
        const Duration(minutes: 10),
        onTimeout: (sink) {
          sink.addError(TimeoutException('Request timed out after 10 minutes'));
          sink.close();
        },
      );
    });

    final errorLink = ErrorLink(onGraphQLError: (request, stream, response) {
      final error = response.errors?.first;
      final isSignInWithToken =
          (request.operation.document.definitions.first as OperationDefinitionNode).name?.value == "signInUsingToken";

      // Log the response data
      if (response.data != null) {
        debugPrint('GraphQL Response Data: ${response.data}');
      }

      if (error != null && error.extensions != null && error.extensions!.isNotEmpty) {
        if (!isSignInWithToken) {
          debugPrint('GraphQL error: ${error.message}');
          final extension = Extensions.fromJson(error.extensions!);
          if (extension.originalError?.statusCode == 401) {
            // Token yenilemeyi dene (async işlem ama ErrorLink senkron olduğu için
            // token yenileme başlatılır ve sonuç beklenmeden login'e yönlendirilir)
            _handleGraphQLUnauthenticated();
          }
          // Firebase devre dışı - CrashlyticsHelper kullanılamıyor
          // try {
          //   CrashlyticsHelper.logError(
          //     'GraphQL error: ${error.message}',
          //     null,
          //   );
          // } catch (e) {
          //   debugPrint('CrashlyticsHelper error: $e');
          // }
        }
      }
      return stream(request);
    });

    final httpLinkWithError = Link.concat(Link.concat(Link.concat(errorLink, timeoutLink), responseLogLink), httpLink);

    clientNotifier.value = GraphQLClient(
      defaultPolicies: DefaultPolicies(
        query: Policies(
          fetch: FetchPolicy.noCache,
        ),
        subscribe: Policies(
          fetch: FetchPolicy.noCache,
          error: ErrorPolicy.all,
          cacheReread: CacheRereadPolicy.ignoreAll,
        ),
        mutate: Policies(
          fetch: FetchPolicy.noCache,
        ),
      ),
      cache: GraphQLCache(),
      link: Link.split(
        (request) => request.isSubscription,
        token == null ? wsLink : Link.concat(authLink!, wsLink),
        token == null ? httpLinkWithError : Link.concat(authLink!, httpLinkWithError),
      ),
      queryRequestTimeout: const Duration(minutes: 10),
    );
  }

  /// GraphQL tarafında unauthenticated hatası alındığında token yenilemeyi dener
  /// Başarısız olursa login'e yönlendirir
  static Future<void> _handleGraphQLUnauthenticated() async {
    try {
      // Önce token yenilemeyi dene
      final authService = AuthService();
      final refreshSuccess = await authService.refreshToken();
      
      if (refreshSuccess) {
        // Token yenilendi, GraphQL client'ı güncelle
        final newToken = await storage.read(key: 'access_token');
        if (newToken != null) {
          setClient(newToken);
          if (kDebugMode) {
            debugPrint('✅ GraphQL token yenilendi');
          }
        }
      } else {
        // Token yenilenemedi → token'ı sil ve login'e yönlendir
        await storage.deleteAll();
        final context = NavigationService().navigatorKey.currentContext;
        if (context != null) {
          NavigationService().navigateToLogin(context);
        }
      }
    } catch (e) {
      // Hata oluştu → token'ı sil ve login'e yönlendir
      if (kDebugMode) {
        debugPrint('❌ GraphQL token yenileme hatası: $e');
      }
      await storage.deleteAll();
      final context = NavigationService().navigatorKey.currentContext;
      if (context != null) {
        NavigationService().navigateToLogin(context);
      }
    }
  }
}
