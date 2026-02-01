import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'colors.dart';
import 'constants.dart';

class AppTheme {

  static ThemeData themeData(BuildContext context) {
    return ThemeData(
      useMaterial3: false,
      primaryColor: colorPrimary,
      focusColor: colorPrimary,
      dividerColor: Colors.transparent,
      fontFamily: appFontFamily,
      // cardTheme: CardTheme(
      //   surfaceTintColor: Colors.white,
      //   elevation: 2,
      //   shadowColor: colorPrimaryDark.withOpacity(0.08),
      //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      //   margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      //   color: Colors.white,
      // ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: colorPrimary,
        selectionHandleColor: colorPrimary,
      ),
      scaffoldBackgroundColor: colorPrimaryLight,
      appBarTheme: AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        backgroundColor: colorPrimaryLight,
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 1,
        iconTheme: const IconThemeData(color: colorPrimaryDark, size: 24),
        titleTextStyle: const TextStyle(
          fontSize: 20,
          color: colorPrimaryDark,
          fontFamily: appFontFamily,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 2,
          shadowColor: colorPrimary.withOpacity(0.35),
          backgroundColor: colorPrimary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          textStyle: const TextStyle(
            fontFamily: appFontFamily,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorGreyLight.withOpacity(0.6)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: colorPrimary, width: 1.5),
        ),
        hintStyle: TextStyle(
          color: colorGrey.withOpacity(0.9),
          fontSize: 14,
          fontFamily: appFontFamily,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: colorPrimaryDark,
        unselectedItemColor: colorGrey,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
        selectedLabelStyle: const TextStyle(
          fontFamily: appFontFamily,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontFamily: appFontFamily,
          fontSize: 12,
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: colorPrimaryDark,
        contentTextStyle: const TextStyle(fontFamily: appFontFamily, color: Colors.white),
      ),
      iconTheme: const IconThemeData(color: Colors.white),
      colorScheme: ThemeData().colorScheme.copyWith(
        primary: colorPrimary,
        secondary: colorAccent,
        brightness: Brightness.light,
        surface: colorPrimaryLight,
      ),
      buttonTheme: Theme.of(context).buttonTheme.copyWith(colorScheme: const ColorScheme.light()),
    );
  }
}
