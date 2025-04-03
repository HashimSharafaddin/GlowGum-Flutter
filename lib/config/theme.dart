import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'colors.dart';
class AppTheme {

  static ThemeData themeData(BuildContext context) {

    return ThemeData(
      useMaterial3: false,
      primaryColor: colorPrimary,
      focusColor: colorPrimary,
      dividerColor: Colors.transparent,

      fontFamily: 'Cairo',

      cardTheme:
      CardTheme(surfaceTintColor: Colors.white),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: colorPrimary,
        selectionHandleColor: colorPrimary,
      ),

      scaffoldBackgroundColor: colorPrimaryLight,
      appBarTheme: const AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        backgroundColor: colorPrimaryLight,
        centerTitle: true,
        elevation: 0,
        iconTheme: IconThemeData(color: colorPrimaryDark),
        titleTextStyle: TextStyle(fontSize: 25, color: colorPrimaryDark , fontFamily: 'Cairo', fontWeight: FontWeight.w600)
      ),
      iconTheme: const IconThemeData(color: Colors.white),
      colorScheme: ThemeData().colorScheme.copyWith(

        primary: colorPrimary,
        secondary: colorAccent,
        brightness: Brightness.light,
      ),

      buttonTheme: Theme.of(context).buttonTheme.copyWith(colorScheme: const ColorScheme.light()),
    );
  }
}
