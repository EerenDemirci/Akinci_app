import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';

class CrashlyticsHelper {
  static void initialize() {
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;
  }

  static void logError(dynamic error, StackTrace? stackTrace) {
    FirebaseCrashlytics.instance.recordError(error, stackTrace);
  }

  static void logFlutterError(FlutterErrorDetails details) {
    FirebaseCrashlytics.instance.recordFlutterError(details);
  }

  static void logException(Exception exception) {
    FirebaseCrashlytics.instance.recordError(exception, StackTrace.empty);
  }

  static void logMessage(String message) {
    FirebaseCrashlytics.instance.log(message);
  }

  static void setUserIdentifier(String identifier) {
    FirebaseCrashlytics.instance.setUserIdentifier(identifier);
  }

  static void setCustomKey(String key, dynamic value) {
    FirebaseCrashlytics.instance.setCustomKey(key, value.toString());
  }
}
