import 'dart:developer';

import 'package:cloudflare_turnstile/cloudflare_turnstile.dart';
import 'package:synclist/src/core/helpers/crashlytic_helper.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class CfTurnstileService {
  static String captchaToken = '';
  static bool _isInitialized = false;
  static CloudflareTurnstile? _turnstile;

  /// Initializes the Cloudflare Turnstile service
  static Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // Initialize an instance of invisible Cloudflare Turnstile with your site key
      _turnstile = CloudflareTurnstile.invisible(
        siteKey: dotenv.get('CATPCHA_KEY'),
        baseUrl: dotenv.get('FILE_URL'),
      );

      _isInitialized = true;
      log('Cloudflare Turnstile initialized successfully');
    } catch (e, stk) {
      log('Failed to initialize Cloudflare Turnstile: $e');
      CrashlyticsHelper.logError(e, stk);
      _isInitialized = false;
    }
  }

  /// Retrieves the CloudFlare Turnstile token using invisible mode.
  static Future<void> updateToken() async {
    if (!_isInitialized) {
      await initialize();
    }

    if (_turnstile == null) {
      log('Cloudflare Turnstile not initialized');
      captchaToken = '';
      return;
    }

    try {
      // Get the Turnstile token
      final token = await _turnstile!.getToken();
      captchaToken = token ?? '';
      log('Cloudflare Turnstile token obtained: ${token != null}');
    } on TurnstileException catch (e, stk) {
      // Handle Turnstile failure
      log('Challenge failed: ${e.message}');
      CrashlyticsHelper.logError(e, stk);
      captchaToken = '';
      rethrow;
    } catch (e, stk) {
      log('Unexpected error getting Turnstile token: $e');
      CrashlyticsHelper.logError(e, stk);
      captchaToken = '';
    }
  }

  /// Disposes of the Turnstile instance
  static void dispose() {
    _turnstile?.dispose();
    _turnstile = null;
    _isInitialized = false;
  }
}
