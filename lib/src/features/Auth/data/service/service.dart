import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:cloudflare_turnstile/cloudflare_turnstile.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/src/core/graphql/authgraphql/mobile_register.graphql.dart';
import 'package:synclist/src/core/graphql/authgraphql/mobile_reset_password.graphql.dart';
import 'package:synclist/src/core/graphql/authgraphql/mobile_send_otp_for_reset_password.graphql.dart';
import 'package:synclist/src/core/graphql/authgraphql/mobile_social_login.graphql.dart';
import 'package:synclist/src/core/graphql/authgraphql/mobile_verify_reset_password_otp.graphql.dart';
import 'package:synclist/src/core/graphql/authgraphql/mobile_verify_signup.graphql.dart';
import 'package:synclist/src/core/graphql/authgraphql/mobile_login.graphql.dart';
import 'package:synclist/src/core/graphql/authgraphql/verify_two_step_otp.graphql.dart';
import 'package:synclist/src/core/graphql/scheme.graphql.dart';
import 'package:synclist/src/core/helpers/device_info_helper.dart';
import 'package:synclist/src/core/network/config.dart';
import 'package:synclist/src/features/Auth/data/models/sign_up_model.dart';
import 'package:synclist/src/features/Auth/data/service/cf_turnstile_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';

class AuthService {
  int _tryCounter = 0;
  Future<String> getCaptchaToken() async {
    if (_tryCounter > 5) {
      _tryCounter = 0;
      throw Exception('Bir hata oluştu. Lütfen tekrar deneyin. Err000');
    }
    if (CfTurnstileService.captchaToken.isEmpty) {
      return Future.delayed(Duration(seconds: 1), () {
        return getCaptchaToken();
      });
    } else {
      _tryCounter = 0;
      return CfTurnstileService.captchaToken;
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
    } on TurnstileException catch (e) {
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

  Future<QueryResult<Mutation_MobileLogin>?> login(String email, String password, BuildContext context) async {
    try {
      // Reset the try counter at the beginning of each login attempt
      String captchaToken = "";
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

      // Get Firebase token with better error handling
      String? firebaseToken;
      try {
        firebaseToken =
            Platform.isIOS ? await FirebaseMessaging.instance.getToken() : await FirebaseMessaging.instance.getToken();
        if (kDebugMode) {
          print('Firebase token obtained: ${firebaseToken != null}');
        }
      } catch (e) {
        if (kDebugMode) {
          print('Error getting Firebase token: $e');
        }
        firebaseToken = "";
      }

      // Get device info
      final packageInfo = await PackageInfo.fromPlatform();
      final majorVersion = double.parse(packageInfo.version.split('.')[0]);
      if (kDebugMode) {
        print('App Version: $majorVersion');
      }
      final deviceInfoHelper = DeviceInfoHelper();
      final deviceId = await deviceInfoHelper.getDeviceId();
      if (kDebugMode) {
        print('Device ID: $deviceId');
      }
      final platform = Platform.isIOS ? "IOS" : "ANDROID";
      final osVersion = Platform.operatingSystemVersion;
      if (kDebugMode) {
        print('OS Version: $osVersion');
      }

      // Create login input
      final loginInput = Input_MobileLoginDto(
        email: email,
        password: password,
        firebaseToken: firebaseToken?.isEmpty ?? true ? "2234234234" : firebaseToken,
        mobileDeviceInfo: Input_MobileDeviceInfoInput(
          deviceId: deviceId,
          appVersion: majorVersion,
          osVersion: osVersion,
          platform: platform,
        ),
        recaptcha: captchaToken,
      );

      // Log the login input for debugging
      if (kDebugMode) {
        print('Login input: ${loginInput.toJson()}');
      }

      // Perform the login mutation
      QueryResult<Mutation_MobileLogin> result = await Config.client.mutate(
        Options_Mutation_MobileLogin(
          variables: Variables_Mutation_MobileLogin(
            loginDto: loginInput,
          ),
        ),
      );
      CfTurnstileService.updateToken();
      // Log the result for debugging

      if (result.hasException) {
        return result;
      }

      // Store the access token and update the client
      if (result.parsedData?.mobileLogin.accessToken != null) {
        await Config.storage.write(key: "access_token", value: result.parsedData!.mobileLogin.accessToken);
        await Config.storage.write(key: 'accept-language', value: result.parsedData!.mobileLogin.langCode);
        // ignore: use_build_context_synchronously
        EasyLocalization.of(context)?.setLocale(Locale(result.parsedData!.mobileLogin.langCode ?? 'en'));
        print("Language Code: ${await Config.storage.read(key: 'accept-language')}");

        Config.setClient(result.parsedData!.mobileLogin.accessToken);

        await Config.initializeClient();
      } else {
        if (kDebugMode) {
          print('Access token is null in the response');
        }
      }

      return result;
    } on TurnstileException catch (e) {
      if (kDebugMode) {
        print("Turnstile exception: ${e.toString()}");
      }
      return null;
    } catch (e) {
      if (kDebugMode) {
        print("Unexpected error during login: ${e.toString()}");
      }
      return null;
    }
  }

  Future<QueryResult<Mutation_MobileSocialLogin>?> loginWithGoogle(BuildContext context) async {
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

      final token = await FirebaseMessaging.instance.getToken();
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
  }

  Future<QueryResult<Mutation_MobileSocialLogin>?> loginWithApple(BuildContext context) async {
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

      final token =
          Platform.isIOS ? await FirebaseMessaging.instance.getToken() : await FirebaseMessaging.instance.getToken();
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
  }

  Future<QueryResult<Mutation_MobileSendOtpForResetPassword>?> sendOtpForResetPassword(String email) async {
    try {
      final captchaToken = await getCaptchaToken();
      if (captchaToken.isEmpty) {
        throw Exception('Bir hata oluştu. Lütfen tekrar deneyin. Err006');
      }
      final result = await Config.client.mutate(
        Options_Mutation_MobileSendOtpForResetPassword(
          variables: Variables_Mutation_MobileSendOtpForResetPassword(
            otpSendInput: Input_OtpSendInput(
              email: email,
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
