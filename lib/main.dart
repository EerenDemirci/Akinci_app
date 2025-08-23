import 'dart:developer';

import 'package:app_links/app_links.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:synclist/firebase_options.dart';
import 'package:synclist/my_app.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/constant/faded_dissmisable_notification.dart';
import 'package:synclist/src/core/helpers/device_info_helper.dart';
import 'package:synclist/src/core/helpers/remote_config_helper.dart';
import 'package:synclist/src/core/router/router_config.dart';
import 'package:synclist/src/features/Auth/data/service/cf_turnstile_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:toastification/toastification.dart';

import 'src/core/helpers/crashlytic_helper.dart';
import 'src/core/network/config.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: 'Environment/.env.prod');

  // Initialize Stripe
  /*try {
    final stripePublishableKey = dotenv.env['STRIPE_PUBLISHABLE_KEY'];
    if (stripePublishableKey == null) {
      throw Exception('STRIPE_PUBLISHABLE_KEY not found in .env file');
    }
    Stripe.publishableKey = stripePublishableKey;
    await Stripe.instance.applySettings();
  } catch (e, stk) {
    log('Stripe Initialization Failed: ${e.toString()}');
    CrashlyticsHelper.logError(e, stk);
  }*/

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize Crashlytics
  CrashlyticsHelper.initialize();

  // Initialize Remote Config
  try {
    await RemoteConfigHelper().initialize();
  } catch (e, stk) {
    log('Remote Config Initialization Failed: ${e.toString()}');
    CrashlyticsHelper.logError(e, stk);
    // Continue app initialization even if remote config fails
  }

  // Initialize Device Info
  try {
    await DeviceInfoHelper().init();
  } catch (e, stk) {
    log(e.toString());
    CrashlyticsHelper.logError(e, stk);
  }

  // Initialize Cloudflare Turnstile
  try {
    await CfTurnstileService.initialize();
  } catch (e, stk) {
    log('Cloudflare Turnstile Initialization Failed: ${e.toString()}');
    CrashlyticsHelper.logError(e, stk);
  }

  // Initialize Firebase Messaging
  try {
    // Request notification permissions
    NotificationSettings settings = await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      log('User granted permission');
    } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
      log('User granted provisional permission');
    } else {
      log('User declined or has not accepted permission');
    }

    // Disable system notifications when app is in foreground
    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: false, // Disable system alert
      badge: false, // Disable badge
      sound: false, // Disable sound
    );

    // Background message handler
    @pragma('vm:entry-point')
    Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      log("Handling a background message: ${message.messageId}");

      // Handle notification tap when app is in background or terminated
      if (message.data['viewName'] == "DreamDetail") {
        // Store the navigation data to be used when app is opened
        log('DreamDetail notification received with id: ${message.data['id']}');
      }
    }

    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Foreground message handler
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      debugPrint('Got a message whilst in the foreground!');
      log(message.notification.toString());
      debugPrint('Message data: ${message.data}');

      if (message.notification?.title == null || message.notification?.body == null) {
        return;
      }

      // Show custom in-app notification only when app is in foreground
      toastification.showCustom(
          autoCloseDuration: Duration(seconds: 5),
          builder: (context, item) {
            return FadeDismissible(
              item: item,
              pauseOnHover: false,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (message.data['id'] == null) return;
                  debugPrint('Tıklandı');
                  log(message.data.toString());
                  toastification.dismiss(item);
                },
                child: Container(
                  padding: EdgeInsets.all(20),
                  margin: EdgeInsets.all(10),
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: AppColors.gradientDream,
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 50.r,
                        height: 50.r,
                        child: Lottie.asset('assets/animations/ruyalog-lottie.json'),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              message.notification?.title ?? '',
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.white,
                                fontFamily: 'Inter',
                              ),
                              softWrap: true,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              message.notification?.body ?? '',
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: AppColors.white,
                              ),
                              softWrap: true,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          });

      if (message.notification != null) {
        print('Message also contained a notification: ${message.notification}');
      }

      PackageInfo packageInfo = await PackageInfo.fromPlatform();

      Config.appVersion = packageInfo.version + '+' + packageInfo.buildNumber;
      Config.appBuildNumber = double.tryParse(packageInfo.buildNumber) ?? 0;
    });
  } catch (e, stk) {
    log('Firebase Messaging Initialization Failed: ${e.toString()}');
    CrashlyticsHelper.logError(e, stk);
  }

  await EasyLocalization.ensureInitialized();
  await initHiveForFlutter();

  // Initialize the client with stored token
  await Config.initializeClient();

  final routers = await createRouter();

  // Her zaman light tema ile başla
  // final savedThemeMode = await AdaptiveTheme.getThemeMode();

  // The promptForPushNotificationsWithUserResponse function will show the iOS or Android push notification prompt. We recommend removing the following code and instead using an In-App Message to prompt for notification permission
  //OneSignal.Notifications.requestPermission(true);

  runApp(
    EasyLocalization(
      useOnlyLangCode: true,
      supportedLocales: const [
        Locale('en'),
        Locale('tr'),
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: GraphQLProvider(
        client: Config.clientNotifier,
        child: MyApp(
          key: MyApp.globalKey,
          savedThemeMode: null, // Her zaman null gönder
          routerConfig: routers,
        ),
      ),
    ),
  );
}
