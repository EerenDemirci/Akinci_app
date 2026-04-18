// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';

/// App color palette
class AppColors {
  /// Primary brand colors (Now Red Theme)
  static const primary = Color(0xffEF4444);
  static const primaryLight2 = Color(0xffFECACA);
  static const primaryLight = Color(0xffF87171);
  static const primaryDark = Color(0xffB91C1C);
  static const primaryDeep = Color(0xff991B1B);
  static const primaryBackground = Color.fromRGBO(243, 244, 246, 1);

  /// Secondary colors
  static const secondary = Color(0xffFFFFFF);

  /// Text colors
  static const textPrimary = Color(0xff1E232C);
  static const textSecondary = Color(0xff4B4B4B);
  static const textTertiary = Color(0xff8E8E93);
  static const textPurple = Color(0xff818CF8);
  static const textBlue = Color(0xff38BDF8);

  /// Grey scale
  static const grey50 = Color(0xffF9FAFB); // grey1
  static const grey100 = Color(0xff8E8E93); // grey2
  static const grey200 = Color(0xffE5E7EB); // grey
  static const grey300 = Color(0xff4B4B4B); // darkGrey
  static const grey400 = Color(0xff9CA3AF); // #9CA3AF rengi
  static const grey800 = Color(0xff2C2C2E); // grey4
  static const grey900 = Color(0xff1C1C1E); // grey3
  static const grey500 = Color(0xff6B7280); // grey
  static const grey600 = Color(0xffE5E7EB); // grey5

  /// Alert & status colors
  static const error = Color(0xffF43F5E);
  static const errorLight = Color(0xffFB7185); // red3
  static const errorDark = Color(0xffF43F5E); // red2
  static const warning = Color(0xffF59E0B); // yellow
  static const info = Color(0xff6373F7); // purple
  static const success = Color(0xff10B981); // changed from blue to emerald for success

  /// Semantic colors
  static const black = Color(0xff1F2937);
  static const white = Color(0xffFFFFFF);
  static const whiteLight = Color(0xffF9FAFB);
  static const purple = Color(0xff6373F7);
  static const purpleDark = Color(0xff1E1A4D); // purple2
  static const burgundy = Color(0xff4D0218);
  static const blue = Color(0xff052F4A);
  static const orange = Color(0xffF59E0B);

  /// UI element colors
  static const fieldBorder = Color.fromRGBO(255, 255, 255, 0.24);
  static const fieldBackground = Color.fromRGBO(255, 255, 255, 0.12);

  /// Gradient collections (Updated for Red Theme)
  static const gradientPrimary = [
    Color(0xFFEF4444),
    Color(0xFFDC2626),
    Color(0xFF991B1B),
  ];

  static const gradientAuth = [
    Color(0xff991B1B),
    Color(0xff000000),
  ];

  static const gradientOptions = [
    Color(0xff814B14),
    Color(0xff000000),
  ];

  static const gradientDream = [
    Color.fromRGBO(239, 68, 68, 1),
    Color(0xff991B1B),
    Color(0xff000000),
    Color.fromARGB(255, 9, 9, 9),
  ];
}
