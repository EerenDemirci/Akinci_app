import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:synclist/src/config/theme/colors.dart';
import 'package:synclist/src/constant/app_dimensions.dart';

class AppTheme {
  static ThemeData lightTheme(BuildContext context) {
    // Local Inter fontunu kullanarak textTheme oluştur
    final baseTextTheme = ThemeData.light().textTheme.apply(
      fontFamily: 'Inter',
      bodyColor: AppColors.grey500,
      displayColor: AppColors.black,
    );
    
    return ThemeData(
      fontFamily: 'Inter', // Global default font
      textTheme: baseTextTheme,
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary, // Floating Action Button'un arka plan rengi
        foregroundColor: AppColors.white, // Floating Action Button'daki icon rengi
        sizeConstraints: const BoxConstraints(
          minWidth: 65,
          minHeight: 65,
        ),
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: AppColors.white, // Floating Action Button'un border rengi
            width: 0,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      dividerColor: AppColors.grey600,
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.error, // Alt navigasyon çubuğunun arka plan rengi
      ),
      scaffoldBackgroundColor: AppColors.primaryBackground, // Ana sayfa arka plan rengi
      bottomSheetTheme: BottomSheetThemeData(
        surfaceTintColor: Theme.of(context).colorScheme.surface,
        backgroundColor: AppColors.white, // Alt modal sayfaların arka plan rengi
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        surfaceTintColor: AppColors.grey200, // AppBar'ın yüzey ton rengi
        titleTextStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 18,
          color: AppColors.grey300, // AppBar başlık yazı rengi
        ),
        iconTheme: IconThemeData(
          color: AppColors.grey300, // AppBar'daki icon renkleri
        ),
      ),

      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.white, // Dialog kutularının arka plan rengi
        surfaceTintColor: AppColors.white, // Dialog kutularının yüzey ton rengi
        titleTextStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.grey300, // Dialog başlık yazı rengi
            ),
        contentTextStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppColors.grey300, // Dialog içerik yazı rengi
            ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: const WidgetStatePropertyAll(AppColors.primary), // Yükseltilmiş butonların arka plan rengi
          textStyle: WidgetStatePropertyAll(
            TextStyle(
              fontFamily: 'Inter',
              color: AppColors.white, // Yükseltilmiş buton yazı rengi
              fontWeight: FontWeight.w600,
            ),
          ),
          foregroundColor: WidgetStatePropertyAll(
            AppColors.white, // Yükseltilmiş buton ön plan rengi (icon ve yazı)
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        fillColor: AppColors.white, // Input alanlarının dolgu rengi
        filled: true,
        focusColor: AppColors.white, // Input alanlarının odaklanma rengi
        labelStyle: TextStyle(color: AppColors.grey300), // Input etiket yazı rengi
        hintStyle: TextStyle(color: AppColors.grey300), // Input ipucu yazı rengi
        suffixIconColor: AppColors.primary, // Suffix icon rengi
        prefixIconColor: AppColors.primary, // Prefix icon rengi
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          borderSide: BorderSide(
            color: AppColors.grey600,
            width: 1,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.primary, // Hata durumunda input border rengi
            width: 1.5,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.primary, // Odaklanmış hata durumunda input border rengi
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.secondary, // Odaklanmış input border rengi
            width: .1,
          ),
        ),
      ),
      colorScheme: ColorScheme.light(
        error: AppColors.error,
        primary: AppColors.primary, // Ana tema rengi
        secondary: AppColors.secondary, // İkincil tema rengi
        onSecondary: AppColors.primary, // İkincil renk üzerindeki yazı/icon rengi
        tertiary: AppColors.primary, // Üçüncül tema rengi
        onTertiary: AppColors.grey300, // Üçüncül renk üzerindeki yazı/icon rengi
        onSurface: AppColors.black, // Yüzey üzerindeki yazı/icon rengi
        surfaceContainerHighest: AppColors.grey600, // Yüzey rengi
      ),
      useMaterial3: true,

      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(vertical: 9),
          ),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          textStyle: const WidgetStatePropertyAll(
            TextStyle(fontSize: 16),
          ),
        ),
      ),
      dropdownMenuTheme: const DropdownMenuThemeData(
        menuStyle: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(
            Color.fromARGB(255, 255, 255, 255), // Dropdown menü arka plan rengi
          ),
          surfaceTintColor: WidgetStatePropertyAll(
            Color.fromARGB(255, 255, 255, 255), // Dropdown menü yüzey ton rengi
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Color(0x99EFF0F8), // Dropdown input dolgu rengi
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(9),
            ),
          ),
          minimumSize: WidgetStatePropertyAll(
            Size(MediaQuery.of(context).size.width, 60),
          ),
          padding: const WidgetStatePropertyAll(EdgeInsets.all(18)),
          foregroundColor: WidgetStatePropertyAll(
            AppColors.white, // Dolu butonların yazı/icon rengi
          ),
        ),
      ),
      brightness: Brightness.light,
    );
  }

  static ThemeData darkTheme(BuildContext context) {
    // Local Inter fontunu kullanarak textTheme oluştur
    final baseTextTheme = ThemeData.dark().textTheme.apply(
      fontFamily: 'Inter',
      bodyColor: AppColors.white,
      displayColor: AppColors.white,
    );

    return ThemeData(
      fontFamily: 'Inter', // Global default font
      textTheme: baseTextTheme,
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary, // Floating Action Button'un arka plan rengi (karanlık tema)
        foregroundColor: AppColors.black, // Floating Action Button'daki icon rengi (karanlık tema)
        sizeConstraints: const BoxConstraints(
          minWidth: 65,
          minHeight: 65,
        ),
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: AppColors.black, // Floating Action Button'un border rengi (karanlık tema)
            width: 0,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.black, // Alt navigasyon çubuğunun arka plan rengi (karanlık tema)
      ),
      scaffoldBackgroundColor: AppColors.black, // Ana sayfa arka plan rengi (karanlık tema)
      bottomSheetTheme: BottomSheetThemeData(
        surfaceTintColor: Theme.of(context).colorScheme.surface,
        backgroundColor: Colors.grey[900], // Alt modal sayfaların arka plan rengi (karanlık tema)
      ),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: AppColors.black, // AppBar arka plan rengi (karanlık tema)
        surfaceTintColor: Colors.grey[900], // AppBar'ın yüzey ton rengi (karanlık tema)
        titleTextStyle: TextStyle(
          fontFamily: 'Inter',
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.white, // AppBar başlık yazı rengi (karanlık tema)
        ),
        iconTheme: IconThemeData(
          color: AppColors.white, // AppBar'daki icon renkleri (karanlık tema)
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.grey[900], // Dialog kutularının arka plan rengi (karanlık tema)
        surfaceTintColor: Colors.grey[900], // Dialog kutularının yüzey ton rengi (karanlık tema)
        titleTextStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.white, // Dialog başlık yazı rengi (karanlık tema)
            ),
        contentTextStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppColors.white, // Dialog içerik yazı rengi (karanlık tema)
            ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ButtonStyle(
          backgroundColor:
              const WidgetStatePropertyAll(AppColors.primary), // Yükseltilmiş butonların arka plan rengi (karanlık tema)
          textStyle: WidgetStatePropertyAll(
            TextStyle(
              fontFamily: 'Inter', // Local font kullan
              color: AppColors.white, // Yükseltilmiş buton yazı rengi (karanlık tema)
              fontWeight: FontWeight.w600,
            ),
          ),
          foregroundColor: WidgetStatePropertyAll(
            AppColors.white, // Yükseltilmiş buton ön plan rengi (karanlık tema)
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        fillColor: AppColors.black, // Input alanlarının dolgu rengi (karanlık tema)
        filled: true,
        focusColor: Colors.grey[700], // Input alanlarının odaklanma rengi (karanlık tema)
        labelStyle: TextStyle(color: AppColors.white), // Input etiket yazı rengi (karanlık tema)
        hintStyle: const TextStyle(color: Colors.white70), // Input ipucu yazı rengi (karanlık tema)
        suffixIconColor: AppColors.primary, // Suffix icon rengi (karanlık tema)
        prefixIconColor: AppColors.primary, // Prefix icon rengi (karanlık tema)
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.secondary, // Aktif input border rengi (karanlık tema)
            width: .5,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.primary, // Hata durumunda input border rengi (karanlık tema)
            width: 1.5,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.primary, // Odaklanmış hata durumunda input border rengi (karanlık tema)
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.secondary, // Odaklanmış input border rengi (karanlık tema)
            width: .1,
          ),
        ),
      ),
      colorScheme: ColorScheme.dark(
        primary: AppColors.primary, // Ana tema rengi (karanlık tema)
        secondary: AppColors.secondary, // İkincil tema rengi (karanlık tema)
        onSecondary: AppColors.primary, // İkincil renk üzerindeki yazı/icon rengi (karanlık tema)
        tertiary: AppColors.primary, // Üçüncül tema rengi (karanlık tema)
        surface: Colors.grey[800]!, // Yüzey rengi (karanlık tema)
        onSurface: AppColors.white, // Yüzey üzerindeki yazı/icon rengi (karanlık tema)
      ),
      useMaterial3: true,
      textButtonTheme: TextButtonThemeData(
        style: ButtonStyle(
          padding: const WidgetStatePropertyAll(
            EdgeInsets.symmetric(vertical: 9),
          ),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          textStyle: const WidgetStatePropertyAll(
            TextStyle(fontSize: 16),
          ),
        ),
      ),
      dropdownMenuTheme: DropdownMenuThemeData(
        menuStyle: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(
            Colors.grey[900]!, // Dropdown menü arka plan rengi (karanlık tema)
          ),
          surfaceTintColor: WidgetStatePropertyAll(
            Colors.grey[900]!, // Dropdown menü yüzey ton rengi (karanlık tema)
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey[800], // Dropdown input dolgu rengi (karanlık tema)
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: ButtonStyle(
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(9),
            ),
          ),
          minimumSize: WidgetStatePropertyAll(
            Size(MediaQuery.of(context).size.width, 60),
          ),
          padding: const WidgetStatePropertyAll(EdgeInsets.all(18)),
          foregroundColor: WidgetStatePropertyAll(
            AppColors.white, // Dolu butonların yazı/icon rengi (karanlık tema)
          ),
        ),
      ),
      brightness: Brightness.dark,
    );
  }

  static CupertinoThemeData cupertinoLightTheme() {
    final baseTextStyle = TextStyle(fontFamily: 'Inter');
    return CupertinoThemeData(
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      barBackgroundColor: AppColors.white,
      scaffoldBackgroundColor: AppColors.primaryBackground,
      textTheme: CupertinoTextThemeData(
        textStyle: baseTextStyle.copyWith(color: AppColors.grey500),
        actionTextStyle: baseTextStyle.copyWith(color: AppColors.primary),
        tabLabelTextStyle: baseTextStyle.copyWith(fontSize: 10),
        navTitleTextStyle: baseTextStyle.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w600, // SemiBold (Inter SemiBold mevcut)
          color: AppColors.grey300,
        ),
        navLargeTitleTextStyle: baseTextStyle.copyWith(
          fontSize: 34,
          fontWeight: FontWeight.bold,
          color: AppColors.grey300,
        ),
        pickerTextStyle: baseTextStyle.copyWith(fontSize: 20, color: AppColors.black),
        dateTimePickerTextStyle:
            baseTextStyle.copyWith(fontSize: 20, color: AppColors.black),
      ),
    );
  }

  static CupertinoThemeData cupertinoDarkTheme() {
    final baseTextStyle = TextStyle(fontFamily: 'Inter');
    return CupertinoThemeData(
      brightness: Brightness.dark,
      primaryColor: AppColors.primary,
      barBackgroundColor: AppColors.black,
      scaffoldBackgroundColor: AppColors.black,
      textTheme: CupertinoTextThemeData(
        textStyle: baseTextStyle.copyWith(color: AppColors.white),
        actionTextStyle: baseTextStyle.copyWith(color: AppColors.primary),
        tabLabelTextStyle: baseTextStyle.copyWith(fontSize: 10),
        navTitleTextStyle: baseTextStyle.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.white,
        ),
        navLargeTitleTextStyle: baseTextStyle.copyWith(
          fontSize: 34,
          fontWeight: FontWeight.bold,
          color: AppColors.white,
        ),
        pickerTextStyle: baseTextStyle.copyWith(fontSize: 20, color: AppColors.white),
        dateTimePickerTextStyle:
            baseTextStyle.copyWith(fontSize: 20, color: AppColors.white),
      ),
    );
  }
}
