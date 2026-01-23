import 'dart:convert';
import 'dart:math';

import 'package:cloudflare_turnstile/cloudflare_turnstile.dart';
import 'package:synclist/src/core/graphql/authgraphql/mobile_register.graphql.dart';
import 'package:synclist/src/core/graphql/authgraphql/mobile_reset_password.graphql.dart';
import 'package:synclist/src/core/graphql/authgraphql/mobile_send_otp_for_reset_password.graphql.dart';
import 'package:synclist/src/core/graphql/authgraphql/mobile_social_login.graphql.dart';
import 'package:synclist/src/core/graphql/authgraphql/mobile_verify_reset_password_otp.graphql.dart';
import 'package:synclist/src/core/graphql/authgraphql/mobile_verify_signup.graphql.dart';
import 'package:synclist/src/core/graphql/authgraphql/verify_two_step_otp.graphql.dart';
import 'package:synclist/src/core/graphql/scheme.graphql.dart';
import 'package:synclist/src/core/helpers/device_info_helper.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:synclist/src/core/network/rest_api_service.dart';
import 'package:synclist/src/core/services/token_refresh_manager.dart';
import 'package:synclist/src/features/Auth/data/models/login_response_model.dart';
import 'package:dio/dio.dart';
import 'package:synclist/src/features/Auth/data/models/sign_up_model.dart';
import 'package:synclist/src/features/Auth/data/service/cf_turnstile_service.dart';
// import 'package:firebase_messaging/firebase_messaging.dart'; // Firebase devre dışı
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

// import 'package:firebase_auth/firebase_auth.dart'; // Firebase devre dışı
import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';

class AuthService {
  int _tryCounter = 0;
  Future<String> getCaptchaToken() async {
    _tryCounter++;
    if (kDebugMode) {
      print("🟠 [getCaptchaToken] Deneme: $_tryCounter");
      print("🟠 [getCaptchaToken] CfTurnstileService.captchaToken: ${CfTurnstileService.captchaToken.isEmpty ? 'BOŞ' : 'VAR (${CfTurnstileService.captchaToken.length} karakter)'}");
    }
    if (_tryCounter > 5) {
      if (kDebugMode) {
        print("🔴 [getCaptchaToken] 5 deneme aşıldı!");
      }
      _tryCounter = 0;
      throw Exception('Bir hata oluştu. Lütfen tekrar deneyin. Err000');
    }
    if (CfTurnstileService.captchaToken.isEmpty) {
      if (kDebugMode) {
        print("🟠 [getCaptchaToken] Token boş, 1 saniye beklenecek...");
      }
      return Future.delayed(Duration(seconds: 1), () {
        return getCaptchaToken();
      });
    } else {
      if (kDebugMode) {
        print("🟢 [getCaptchaToken] Token bulundu!");
      }
      _tryCounter = 0;
      return CfTurnstileService.captchaToken;
    }
  }

  Future<LoginResponseModel?> login(String email, String password) async {
    //final token = await FirebaseMessaging.instance.getToken();
    final deviceInfoHelper = DeviceInfoHelper();
    final deviceId = await deviceInfoHelper.getDeviceId();
    final result = await RestApiService.instance.dio.post('/auth/login', data: {
      "email": email,
      "password": password,
      "device_name": deviceId,
      "firebase_device_token": "token??",
      "revoke_other_tokens": false
    });
    if (result.statusCode == 200) {
      final token = result.data['data']['token'];
      await Config.storage.write(key: "access_token", value: token);
      
      // GraphQL client'ı güncelle
      Config.setClient(token);
      
      // Token refresh manager'ı başlat (login sonrası ilk refresh'i atla - yeni token zaten geçerli)
      TokenRefreshManager.instance.initialize();
      TokenRefreshManager.instance.startPeriodicRefresh(skipInitialRefresh: true);

      return LoginResponseModel.fromJson(result.data);
    } else {
      return LoginResponseModel.fromJson(result.data);
    }
  }

  Future<QueryResult<Mutation_MobileRegister>?> signUp(SignUpModel signUpModel, BuildContext context) async {
    try {
      String captchaToken = '';
      try {
        captchaToken = await getCaptchaToken();
        if (captchaToken.isEmpty) {
          // Try to update the token directly if it's empty
          await CfTurnstileService.updateToken();
          captchaToken = CfTurnstileService.captchaToken;

          if (captchaToken.isEmpty) {
            throw Exception('Captcha token could not be obtained. Please try again.');
          }
        }
      } catch (e) {
        if (kDebugMode) {
          print('Error getting captcha token: $e');
        }
        // Continue with a fallback token for testing
        captchaToken = "1231232133213";
      }
      final locale = Localizations.localeOf(context);
      final language = locale.languageCode;
      await Config.storage.write(key: 'accept-language', value: language);

      QueryResult<Mutation_MobileRegister> result = await Config.client.mutate(
        Options_Mutation_MobileRegister(
          variables: Variables_Mutation_MobileRegister(
            registerDto: Input_MobileRegisterDto(
              email: signUpModel.email,
              password: signUpModel.password,
              recaptcha: captchaToken,
              firstname: signUpModel.firstName,
              lastname: signUpModel.lastName,
              languageCode: language,
            ),
          ),
        ),
      );
      if (kDebugMode) {
        print("*******************");
        print(result.exception?.graphqlErrors.first.message);
        print("*******************");
      }

      CfTurnstileService.updateToken();
      if (result.hasException) {
        return result;
      }

      return result;
    } on TurnstileException {
      return null;
    }
  }

  Future<QueryResult<Mutation_MobileVerifySignupOtp>?> verifySignupOtp(String email, String otp) async {
    try {
      final captchaToken = await getCaptchaToken();
      if (captchaToken.isEmpty) {
        throw Exception('Bir hata oluştu. Lütfen tekrar deneyin. Err002');
      }

      QueryResult<Mutation_MobileVerifySignupOtp> result = await Config.client.mutate(
        Options_Mutation_MobileVerifySignupOtp(
          variables: Variables_Mutation_MobileVerifySignupOtp(
            verifyOtpInput: Input_VerifyOtpInput(
              email: email,
              otp: otp,
              recaptcha: captchaToken,
            ),
          ),
        ),
      );
      CfTurnstileService.updateToken();
      if (result.hasException) {
        return result;
      }
      return result;
    } catch (e) {
      return null;
    }
  }

  Future<QueryResult<Mutation_MobileSocialLogin>?> loginWithGoogle(BuildContext context) async {
    // Firebase devre dışı - Google Sign In kullanılamıyor
    if (kDebugMode) {
      print('Google Sign In devre dışı - Firebase gerekli');
    }
    return null;
    
    /* Firebase devre dışı - Kod yorum satırına alındı
    try {
      // Google Sign In with web client ID
      final GoogleSignIn googleSignIn = GoogleSignIn(
        scopes: [
          'email',
          'profile',
        ],
      );

      // Sign out first to ensure clean state
      await googleSignIn.signOut();

      final GoogleSignInAccount? googleUser = await googleSignIn.signIn();
      if (googleUser == null) {
        if (kDebugMode) {
          print('Google Sign-in cancelled by user');
        }
        throw Exception('Google girişi iptal edildi');
      }

      if (kDebugMode) {
        print('Google Sign-in successful: ${googleUser.email}');
      }

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;
      if (kDebugMode) {
        print('Google Auth Token obtained: ${googleAuth.accessToken != null}');
      }

      if (googleAuth.accessToken == null) {
        throw Exception('Google access token alınamadı');
      }

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase with the Google credential
      final userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
      final currentUser = userCredential.user;

      if (currentUser == null) {
        if (kDebugMode) {
          print('Firebase user is null after Google sign-in');
        }
        throw Exception('Firebase kullanıcısı bulunamadı');
      }

      if (kDebugMode) {
        print('Firebase sign-in successful: ${currentUser.email}');
      }

      final captchaToken = await getCaptchaToken();
      if (captchaToken.isEmpty) {
        throw Exception('Bir hata oluştu. Lütfen tekrar deneyin. Err005');
      }

      // Get the ID token from Firebase Auth
      final idToken = await currentUser.getIdToken();
      if (kDebugMode) {
        print('Firebase ID token obtained: ${idToken != null}');
      }

      if (idToken == null) {
        throw Exception('Firebase ID token alınamadı');
      }

      // ignore: use_build_context_synchronously

      // Firebase Messaging token'ı al - Firebase initialize edilmemişse null döndür
      String? token;
      try {
        token = await FirebaseMessaging.instance.getToken();
      } catch (e) {
        if (kDebugMode) {
          print('Firebase Messaging token alınamadı: $e');
        }
        token = null;
      }
      
      final packageInfo = await PackageInfo.fromPlatform();
      final majorVersion = double.parse(packageInfo.version.split('.')[0]);
      final deviceInfoHelper = DeviceInfoHelper();
      final deviceId = await deviceInfoHelper.getDeviceId();
      final platform = Platform.isIOS ? "IOS" : "ANDROID";
      final osVersion = Platform.operatingSystemVersion;

      // Print the data that would be sent to API
      if (kDebugMode) {
        print('Google Sign-in Data:');
        print('Email: ${currentUser.email}');
        print('Firebase ID Token:');
        printInChunks(idToken);
        print('Firebase Token:');
        printInChunks(token ?? '');
        print('Recaptcha:');
        printInChunks(captchaToken);
        print('Device Info:');
        print('  - Device ID: $deviceId');
        print('  - App Version: $majorVersion');
        print('  - OS Version: $osVersion');
        print('  - Platform: $platform');
      }
      final locale = Localizations.localeOf(context);
      final language = locale.languageCode;

      QueryResult<Mutation_MobileSocialLogin> result = await Config.client.mutate(
        Options_Mutation_MobileSocialLogin(
          variables: Variables_Mutation_MobileSocialLogin(
            socialLoginDto: Input_SocialLoginDto(
              firebaseIdToken: idToken,
              firebaseToken: token ?? "",
              mobileDeviceInfo: Input_MobileDeviceInfoInput(
                deviceId: deviceId,
                appVersion: majorVersion,
                osVersion: osVersion,
                platform: platform,
              ),
              recaptcha: captchaToken,
              languageCode: language,
            ),
          ),
        ),
      );
      CfTurnstileService.updateToken();
      if (result.hasException) {
        if (kDebugMode) {
          print('Social login error: ${result.exception?.graphqlErrors.first.message}');
        }
        return result;
      }

      if (result.parsedData?.mobileSocialLogin.accessToken != null) {
        await Config.storage.write(key: "access_token", value: result.parsedData!.mobileSocialLogin.accessToken);
        await Config.storage.write(key: 'accept-language', value: result.parsedData!.mobileSocialLogin.langCode);
        // ignore: use_build_context_synchronously
        EasyLocalization.of(context)?.setLocale(Locale(result.parsedData!.mobileSocialLogin.langCode ?? 'en'));
        print("Language Code: ${await Config.storage.read(key: 'accept-language')}");

        Config.setClient(result.parsedData!.mobileSocialLogin.accessToken);

        await Config.initializeClient();
      } else {
        if (kDebugMode) {
          throw Exception('Access token alınamadı');
        }
      }

      return result;
    } on PlatformException catch (e) {
      if (kDebugMode) {
        print('Google Sign-in Platform Error: ${e.code} - ${e.message}');
        if (e.code == 'sign_in_failed') {
          print('Sign in failed. Please check your Google Sign-In configuration.');
        }
      }
      return null;
    } catch (e) {
      if (kDebugMode) {
        print('Google Sign-in Error: $e');
      }
      return null;
    }
    */
  }

  Future<QueryResult<Mutation_MobileSocialLogin>?> loginWithApple(BuildContext context) async {
    // Firebase devre dışı - Apple Sign In kullanılamıyor
    if (kDebugMode) {
      print('Apple Sign In devre dışı - Firebase gerekli');
    }
    return null;
    
    /* Firebase devre dışı - Kod yorum satırına alındı
    try {
      // Start the Apple Sign In flow
      final rawNonce = generateNonce();
      final hashedNonce = sha256ofString(rawNonce);
      if (kDebugMode) {
        print("🧪 RAW NONCE: $rawNonce");
        print("🧪 HASHED NONCE: $hashedNonce");
      }

      // Request credential for the sign in with Apple flow
      final appleCredential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      // Eğer email gelmezse hata fırlat

      if (kDebugMode) {
        print("✅ Apple'dan gelen kimlik bilgisi alındı:");
        print("→ ID Token: ${appleCredential.identityToken != null ? 'VAR' : 'YOK'}");
        // ignore: unnecessary_null_comparison
        print("→ Authorization Code: ${appleCredential.authorizationCode != null ? 'VAR' : 'YOK'}");
        print("→ Email: ${appleCredential.email}");
        print("→ User Identifier: ${appleCredential.userIdentifier}");
      }

      if (appleCredential.identityToken == null) {
        throw Exception("❌ Identity token yok");
      }

      // Apple ID Token'ı decode edip nonce kontrolü
      final jwtPayloadBase64 = appleCredential.identityToken!.split('.')[1];
      final normalizedPayload = base64Url.normalize(jwtPayloadBase64);
      final payloadMap = json.decode(utf8.decode(base64Url.decode(normalizedPayload)));
      if (kDebugMode) {
        print("🧾 Apple Token içeriği:");
        print(jsonEncode(payloadMap));
        print("🆚 Token nonce: ${payloadMap['nonce']}");
        print("🆚 Beklenen (hashed) nonce: $hashedNonce");
      }

      // Firebase'e giriş
      final oauthCredential = OAuthProvider("apple.com").credential(
        idToken: appleCredential.identityToken,
        accessToken: appleCredential.authorizationCode,
      );

      // Sign in to Firebase with the Apple credential
      final userCredential = await FirebaseAuth.instance.signInWithCredential(oauthCredential);
      final currentUser = userCredential.user;
      if (kDebugMode) {
        print("🎉 Firebase giriş başarılı: ${currentUser?.email}");
      }

      final captchaToken = await getCaptchaToken();
      if (captchaToken.isEmpty) {
        throw Exception('Bir hata oluştu. Lütfen tekrar deneyin. Err005');
      }

      // Get the ID token from Firebase Auth
      final idToken = await currentUser?.getIdToken();
      if (kDebugMode) {
        print('Firebase ID token obtained: ${idToken != null}');
      }

      // Firebase Messaging token'ı al - Firebase initialize edilmemişse null döndür
      String? token;
      try {
        token = await FirebaseMessaging.instance.getToken();
      } catch (e) {
        if (kDebugMode) {
          print('Firebase Messaging token alınamadı: $e');
        }
        token = null;
      }
      
      final packageInfo = await PackageInfo.fromPlatform();
      final majorVersion = double.parse(packageInfo.version.split('.')[0]);
      final deviceInfoHelper = DeviceInfoHelper();
      final deviceId = await deviceInfoHelper.getDeviceId();
      final platform = Platform.isIOS ? "IOS" : "ANDROID";
      final osVersion = Platform.operatingSystemVersion;

      // Print the data that would be sent to API
      if (kDebugMode) {
        print('Apple Sign-in Data:');
        print('Email: ${currentUser?.email}');
        print('Firebase ID Token:');
        printInChunks(idToken ?? '');
        print('Firebase Token:');
        printInChunks(token ?? '');
        print('Recaptcha:');
        printInChunks(captchaToken);
        print('Device Info:');
        print('  - Device ID: $deviceId');
        print('  - App Version: $majorVersion');
        print('  - OS Version: $osVersion');
        print('  - Platform: $platform');
      }
      if (kDebugMode) {
        print("*******************");
        printInChunks(idToken ?? '');
        print("*******************");
      }

      final locale = Localizations.localeOf(context);
      final language = locale.languageCode;

      QueryResult<Mutation_MobileSocialLogin> result = await Config.client.mutate(
        Options_Mutation_MobileSocialLogin(
          variables: Variables_Mutation_MobileSocialLogin(
            socialLoginDto: Input_SocialLoginDto(
              firebaseIdToken: idToken ?? "",
              firebaseToken: token ?? "",
              mobileDeviceInfo: Input_MobileDeviceInfoInput(
                deviceId: deviceId,
                appVersion: majorVersion,
                osVersion: osVersion,
                platform: platform,
              ),
              recaptcha: captchaToken,
              languageCode: language,
            ),
          ),
        ),
      );
      CfTurnstileService.updateToken();
      if (result.hasException) {
        return result;
      } else {
        await Config.storage.write(key: "access_token", value: result.parsedData!.mobileSocialLogin.accessToken);
        await Config.storage.write(key: 'accept-language', value: result.parsedData!.mobileSocialLogin.langCode);
        // ignore: use_build_context_synchronously
        EasyLocalization.of(context)?.setLocale(Locale(result.parsedData!.mobileSocialLogin.langCode ?? 'en'));
        print("Language Code: ${await Config.storage.read(key: 'accept-language')}");
        Config.setClient(result.parsedData!.mobileSocialLogin.accessToken);
        await Config.initializeClient();
      }

      return result;
    } catch (e) {
      if (kDebugMode) {
        print("🔥 HATA: $e");
      }
      if (e is PlatformException) {
        if (kDebugMode) {
          print("📱 Platform Hatası → Code: ${e.code}, Message: ${e.message}");
        }
      }
      return null;
    }
    */
  }

  /// REST API ile şifre sıfırlama e-postası gönderir
  /// Kullanıcının e-postasına reset link'i gönderilir
  Future<Map<String, dynamic>?> sendForgotPasswordEmail(String email) async {
    if (kDebugMode) {
      print("🟡 [AuthService] sendForgotPasswordEmail başladı");
      print("🟡 [AuthService] Email: $email");
    }
    try {
      final result = await RestApiService.instance.dio.post(
        '/auth/forgot-password',
        data: {
          'email': email,
        },
      );
      
      if (kDebugMode) {
        print("🟢 [AuthService] REST API yanıtı geldi");
        print("🟢 [AuthService] Status: ${result.statusCode}");
        print("🟢 [AuthService] Data: ${result.data}");
      }
      
      if (result.statusCode == 200 || result.statusCode == 201) {
        return {
          'success': result.data['success'] ?? true,
          'message': result.data['message'] ?? 'Şifre sıfırlama bağlantısı e-posta adresinize gönderildi.',
        };
      } else {
        return {
          'success': false,
          'message': result.data['message'] ?? 'Bir hata oluştu.',
        };
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("🔴 [AuthService] DioException: ${e.message}");
        print("🔴 [AuthService] Response: ${e.response?.data}");
      }
      return {
        'success': false,
        'message': e.response?.data?['message'] ?? 'Bir hata oluştu. Lütfen tekrar deneyin.',
      };
    } catch (e) {
      if (kDebugMode) {
        print("🔴 [AuthService] HATA: $e");
      }
      return {
        'success': false,
        'message': 'Bir hata oluştu. Lütfen tekrar deneyin.',
      };
    }
  }

  /// REST API ile şifre sıfırlama (token ile)
  Future<Map<String, dynamic>?> resetPasswordWithToken(String token, String email, String password, String passwordConfirmation) async {
    if (kDebugMode) {
      print("🟡 [AuthService] resetPasswordWithToken başladı");
      print("🟡 [AuthService] Token: ${token.substring(0, 10)}...");
      print("🟡 [AuthService] Email: $email");
    }
    try {
      final result = await RestApiService.instance.dio.post(
        '/auth/reset-password',
        data: {
          'token': token,
          'email': email,
          'password': password,
          'password_confirmation': passwordConfirmation,
        },
      );
      
      if (kDebugMode) {
        print("🟢 [AuthService] REST API yanıtı geldi");
        print("🟢 [AuthService] Status: ${result.statusCode}");
        print("🟢 [AuthService] Data: ${result.data}");
      }
      
      if (result.statusCode == 200 || result.statusCode == 201) {
        return {
          'success': result.data['success'] ?? true,
          'message': result.data['message'] ?? 'Şifreniz başarıyla değiştirildi.',
        };
      } else {
        return {
          'success': false,
          'message': result.data['message'] ?? 'Bir hata oluştu.',
        };
      }
    } on DioException catch (e) {
      if (kDebugMode) {
        print("🔴 [AuthService] DioException: ${e.message}");
        print("🔴 [AuthService] Response: ${e.response?.data}");
      }
      return {
        'success': false,
        'message': e.response?.data?['message'] ?? 'Bir hata oluştu. Lütfen tekrar deneyin.',
      };
    } catch (e) {
      if (kDebugMode) {
        print("🔴 [AuthService] HATA: $e");
      }
      return {
        'success': false,
        'message': 'Bir hata oluştu. Lütfen tekrar deneyin.',
      };
    }
  }

  // ESKİ GraphQL metodu - artık kullanılmıyor
  @Deprecated('Use sendForgotPasswordEmail instead')
  Future<QueryResult<Mutation_MobileSendOtpForResetPassword>?> sendOtpForResetPassword(String email) async {
    if (kDebugMode) {
      print("⚠️ [AuthService] sendOtpForResetPassword DEPRECATED - sendForgotPasswordEmail kullanın");
    }
    return null;
  }

  /// REST API ile kullanıcı kaydı
  Future<Map<String, dynamic>?> registerWithRestApi({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    String? phoneNumber,
    String? firebaseDeviceToken,
  }) async {
    if (kDebugMode) {
      print("🟡 [AuthService] registerWithRestApi başladı");
      print("🟡 [AuthService] Name: $name, Email: $email");
    }
    try {
      final response = await RestApiService.instance.dio.post(
        '/auth/register',
        data: {
          'name': name,
          'email': email,
          'password': password,
          'password_confirmation': passwordConfirmation,
          if (phoneNumber != null && phoneNumber.isNotEmpty) 'phone_number': phoneNumber,
          if (firebaseDeviceToken != null && firebaseDeviceToken.isNotEmpty) 'firebase_device_token': firebaseDeviceToken,
        },
      );
      
      if (kDebugMode) {
        print("🟢 [AuthService] REST API yanıtı geldi");
        print("🟢 [AuthService] Status: ${response.statusCode}");
        print("🟢 [AuthService] Data: ${response.data}");
      }
      
      final data = response.data;
      
      if (response.statusCode == 200 || response.statusCode == 201) {
        if (data['success'] == true) {
          // Token varsa kaydet
          if (data['data'] != null && data['data']['token'] != null) {
            await Config.storage.write(key: 'access_token', value: data['data']['token']);
            if (kDebugMode) {
              print("🟢 [AuthService] Token kaydedildi");
            }
          }
          
          // User bilgilerini kaydet
          if (data['user'] != null) {
            await Config.storage.write(key: 'user', value: jsonEncode(data['user']));
            if (kDebugMode) {
              print("🟢 [AuthService] User bilgileri kaydedildi");
            }
          }
        }
        
        return {
          'success': data['success'] ?? true,
          'message': data['message'] ?? 'Kayıt başarılı!',
          'data': data['data'],
          'user': data['user'],
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Bir hata oluştu.',
          'errors': data['errors'],
        };
      }
    } on DioException catch (e) {
        if (kDebugMode) {
        print("🔴 [AuthService] DioException: ${e.message}");
        print("🔴 [AuthService] Response: ${e.response?.data}");
      }
      
      // Validation hataları için detaylı mesaj
      String errorMessage = 'Bir hata oluştu. Lütfen tekrar deneyin.';
      if (e.response?.data != null) {
        final responseData = e.response!.data;
        if (responseData['message'] != null) {
          errorMessage = responseData['message'];
        } else if (responseData['errors'] != null) {
          // İlk hatayı al
          final errors = responseData['errors'] as Map<String, dynamic>;
          if (errors.isNotEmpty) {
            final firstError = errors.values.first;
            if (firstError is List && firstError.isNotEmpty) {
              errorMessage = firstError.first.toString();
            }
          }
        }
      }
      
      return {
        'success': false,
        'message': errorMessage,
        'errors': e.response?.data?['errors'],
      };
    } catch (e) {
      if (kDebugMode) {
        print("🔴 [AuthService] HATA: $e");
      }
      return {
        'success': false,
        'message': 'Bir hata oluştu. Lütfen tekrar deneyin.',
      };
    }
  }

  Future<QueryResult<Mutation_MobileVerifyResetPasswordOtp>?> verifyResetPasswordOtp(String email, String otp) async {
    try {
      final captchaToken = await getCaptchaToken();
      if (captchaToken.isEmpty) {
        throw Exception('Bir hata oluştu. Lütfen tekrar deneyin. Err007');
      }
      final result = await Config.client.mutate(
        Options_Mutation_MobileVerifyResetPasswordOtp(
          variables: Variables_Mutation_MobileVerifyResetPasswordOtp(
            verifyOtpInput: Input_VerifyOtpInput(
              email: email,
              otp: otp,
              recaptcha: captchaToken,
            ),
          ),
        ),
      );
      CfTurnstileService.updateToken();
      return result;
    } catch (e) {
      if (kDebugMode) {
        print("🔥 HATA: $e");
      }
      if (e is PlatformException) {
        if (kDebugMode) {
          print("📱 Platform Hatası → Code: ${e.code}, Message: ${e.message}");
        }
      }
      return null;
    }
  }

  Future<QueryResult<Mutation_MobileResetPassword>?> resetPassword(String resetToken, String password) async {
    try {
      final captchaToken = await getCaptchaToken();
      if (captchaToken.isEmpty) {
        throw Exception('Bir hata oluştu. Lütfen tekrar deneyin. Err008');
      }
      final result = await Config.client.mutate(
        Options_Mutation_MobileResetPassword(
          variables: Variables_Mutation_MobileResetPassword(
            passwordResetInput: Input_PasswordResetInput(
              passwordResetToken: resetToken,
              password: password,
              recaptcha: captchaToken,
            ),
          ),
        ),
      );
      CfTurnstileService.updateToken();
      return result;
    } catch (e) {
      if (kDebugMode) {
        print("🔥 HATA: $e");
      }
      if (e is PlatformException) {
        if (kDebugMode) {
          print("📱 Platform Hatası → Code: ${e.code}, Message: ${e.message}");
        }
      }
      return null;
    }
  }

  Future<QueryResult<Mutation_VerifyTwoStepOtp>?> verifyTwoStepOtp(String tempToken, String otp, String email) async {
    try {
      final result = await Config.client.mutate(
        Options_Mutation_VerifyTwoStepOtp(
          variables: Variables_Mutation_VerifyTwoStepOtp(
            verifyOtpInput: Input_VerifyTwoStepDto(
              email: email,
              otp: otp,
              tempToken: tempToken,
            ),
          ),
        ),
      );
      CfTurnstileService.updateToken();
      if (result.hasException) {
        return result;
      } else {
        await Config.storage.write(key: "access_token", value: result.parsedData!.verifyTwoStepOtp.accessToken);
        Config.setClient(result.parsedData!.verifyTwoStepOtp.accessToken);
        await Config.initializeClient();
      }
      return result;
    } catch (e) {
      if (kDebugMode) {
        print("🔥 HATA: $e");
      }
      return null;
    }
  }

  /// Token'ı yeniler - Refresh API'sini çağırır
  /// 
  /// Returns: Yeni token başarıyla alındıysa true, aksi halde false
  Future<bool> refreshToken() async {
    try {
      final currentToken = await Config.storage.read(key: 'access_token');
      
      // Token yoksa refresh yapılamaz
      if (currentToken == null || currentToken.isEmpty) {
        return false;
      }

      // Refresh API'sini çağır - skipRetry flag'i ile sonsuz döngüyü önle
      final result = await RestApiService.instance.dio.post(
        '/auth/refresh',
        options: Options(
          headers: {
            'Authorization': 'Bearer $currentToken',
          },
          extra: {
            'skipRetry': true, // Retry mekanizmasını atla
          },
        ),
      );

      if (result.statusCode == 200 && result.data['success'] == true) {
        // Yeni token'ı kaydet
        final newToken = result.data['data']['token'];
        await Config.storage.write(key: 'access_token', value: newToken);
        
        // GraphQL client'ı da güncelle
        Config.setClient(newToken);
        
        if (kDebugMode) {
          print('✅ Token başarıyla yenilendi');
        }
        
        return true;
      } else {
        if (kDebugMode) {
          print('⚠️ Token yenileme başarısız: ${result.data}');
        }
        return false;
      }
    } catch (e) {
      if (kDebugMode) {
        print('❌ Token yenileme hatası: $e');
      }
      return false;
    }
  }

  Future<bool> logout() async {
    // Token refresh'i durdur
    TokenRefreshManager.instance.stopRefresh();
    
    try {
      final result = await RestApiService.instance.dio.post('/auth/logout');
      if (result.statusCode == 200) {
        if (kDebugMode) {
          print('Logout başarılı: ${result.data}');
        }
        return true;
      } else {
        if (kDebugMode) {
          print('Logout hatası: ${result.statusCode}');
        }
        return false;
      }
    } catch (e) {
      if (kDebugMode) {
        print("🔥 Logout HATA: $e");
      }
      // Hata olsa bile logout işlemini devam ettir
      return false;
    }
  }

  /// Tüm cihazlardan çıkış yapar
  Future<Map<String, dynamic>?> logoutAll() async {
    // Token refresh'i durdur
    TokenRefreshManager.instance.stopRefresh();
    
    try {
      final result = await RestApiService.instance.dio.post('/auth/logout-all');
      if (result.statusCode == 200) {
        if (kDebugMode) {
          print('Logout All başarılı: ${result.data}');
        }
        return {
          'success': result.data['success'] ?? true,
          'message': result.data['message'] ?? 'Tüm cihazlardan başarıyla çıkış yapıldı.',
          'data': result.data['data'],
        };
      } else {
        if (kDebugMode) {
          print('Logout All hatası: ${result.statusCode}');
        }
        return {
          'success': false,
          'message': result.data['message'] ?? 'Çıkış yapılırken bir hata oluştu.',
        };
      }
    } catch (e) {
      if (kDebugMode) {
        print("🔥 Logout All HATA: $e");
      }
      return {
        'success': false,
        'message': 'Çıkış yapılırken bir hata oluştu.',
      };
    }
  }

  /// Kullanıcının tüm token'larını getirir
  Future<Map<String, dynamic>?> getTokens() async {
    try {
      final result = await RestApiService.instance.dio.get('/auth/tokens');
      if (result.statusCode == 200) {
        if (kDebugMode) {
          print('Tokens başarıyla alındı: ${result.data}');
        }
        return {
          'success': result.data['success'] ?? true,
          'message': result.data['message'] ?? 'Token\'lar başarıyla getirildi.',
          'data': result.data['data'],
        };
      } else {
        if (kDebugMode) {
          print('Tokens hatası: ${result.statusCode}');
        }
        return {
          'success': false,
          'message': result.data['message'] ?? 'Token\'lar getirilirken bir hata oluştu.',
        };
      }
    } catch (e) {
      if (kDebugMode) {
        print("🔥 Get Tokens HATA: $e");
      }
      return {
        'success': false,
        'message': 'Token\'lar getirilirken bir hata oluştu.',
      };
    }
  }
}

String generateNonce([int length = 16]) {
  final charset = '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
  final random = Random.secure();
  return List.generate(length, (_) => charset[random.nextInt(charset.length)]).join();
}

String sha256ofString(String input) {
  final bytes = utf8.encode(input);
  final digest = sha256.convert(bytes);
  return base64Url.encode(digest.bytes).replaceAll('=', '');
}

void printInChunks(String text, {int chunkSize = 100}) {
  for (var i = 0; i < text.length; i += chunkSize) {
    if (kDebugMode) {
      print(text.substring(i, i + chunkSize > text.length ? text.length : i + chunkSize));
    }
  }
}
