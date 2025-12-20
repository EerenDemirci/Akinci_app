import 'package:flutter/material.dart';
import '../theme/colors.dart';

/// Typography system for the application
/// Provides predefined text styles that can be used throughout the app
/// All styles can be customized with copyWith
class CustomText {
  /// Get the base text style with default properties
  static TextStyle _getBaseTextStyle({
    required double fontSize,
    FontWeight fontWeight = FontWeight.normal,
    Color? color,
    double? height,
    TextDecoration? decoration,
    double? letterSpacing,
  }) {
    return TextStyle(
      fontFamily: 'Inter',
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color ?? AppColors.textPrimary,
      height: height,
      decoration: decoration,
      letterSpacing: letterSpacing,
    );
  }

  /// Display text styles (largest)
  static TextStyle displayLarge({Color? color}) => _getBaseTextStyle(
        fontSize: 57,
        fontWeight: FontWeight.bold,
        color: color,
        height: 1.2,
      );

  static TextStyle displayMedium({Color? color}) => _getBaseTextStyle(
        fontSize: 45,
        fontWeight: FontWeight.bold,
        color: color,
        height: 1.2,
      );

  static TextStyle displaySmall({Color? color}) => _getBaseTextStyle(
        fontSize: 36,
        fontWeight: FontWeight.bold,
        color: color,
        height: 1.2,
      );

  /// Heading text styles
  static TextStyle headingLarge({Color? color}) => _getBaseTextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: color,
        height: 1.3,
      );

  static TextStyle headingMedium({Color? color}) => _getBaseTextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: color,
        height: 1.3,
      );

  static TextStyle headingSmall({Color? color}) => _getBaseTextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: color,
        height: 1.3,
      );

  /// Title text styles
  static TextStyle titleLarge({Color? color}) => _getBaseTextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600, // SemiBold
        color: color,
        height: 1.4,
      );

  static TextStyle titleMedium({Color? color}) => _getBaseTextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600, // SemiBold
        color: color,
        height: 1.4,
      );

  static TextStyle titleSmall({Color? color}) => _getBaseTextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600, // SemiBold
        color: color,
        height: 1.4,
      );

  /// Body text styles
  static TextStyle bodyLarge({
    Color? color,
    FontWeight? fontWeight,
  }) =>
      _getBaseTextStyle(
        fontSize: 16,
        fontWeight: fontWeight ?? FontWeight.normal,
        color: color,
        height: 1.5,
      );

  static TextStyle bodyMedium({
    Color? color,
    FontWeight? fontWeight,
  }) =>
      _getBaseTextStyle(
        fontSize: 14,
        fontWeight: fontWeight ?? FontWeight.normal,
        color: color,
        height: 1.5,
      );

  static TextStyle bodySmall({
    Color? color,
    FontWeight? fontWeight,
  }) =>
      _getBaseTextStyle(
        fontSize: 12,
        fontWeight: fontWeight ?? FontWeight.normal,
        color: color,
        height: 1.5,
      );

  /// Caption text styles
  static TextStyle captionLarge({Color? color}) => _getBaseTextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.textTertiary,
        height: 1.5,
      );

  static TextStyle captionMedium({Color? color}) => _getBaseTextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.textTertiary,
        height: 1.5,
      );

  static TextStyle captionSmall({Color? color}) => _getBaseTextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: color ?? AppColors.textTertiary,
        height: 1.5,
      );

  /// Button text styles
  static TextStyle buttonLarge({Color? color}) => _getBaseTextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.white,
        letterSpacing: 0.5,
      );

  static TextStyle buttonMedium({Color? color}) => _getBaseTextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.white,
        letterSpacing: 0.5,
      );

  static TextStyle buttonSmall({Color? color}) => _getBaseTextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: color ?? AppColors.white,
        letterSpacing: 0.5,
      );

  /// Label text styles
  static TextStyle labelLarge({Color? color}) => _getBaseTextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: color,
      );

  static TextStyle labelMedium({Color? color}) => _getBaseTextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: color,
      );

  static TextStyle labelSmall({Color? color}) => _getBaseTextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: color,
      );

  /// Custom text style - her duruma uygun esnek kullanım
  /// TextStyle(...) yerine CustomText.custom(...) kullanın
  /// Örnek: CustomText.custom(fontSize: 14, color: Colors.red)
  static TextStyle custom({
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
    double? letterSpacing,
    TextDecoration? decoration,
  }) {
    return TextStyle(
      fontFamily: 'Inter',
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
      decoration: decoration,
    );
  }
}
