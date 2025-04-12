import 'package:glowgum_flutter/config/app/dental_app.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'config/colors.dart';
import 'injection_container.dart' as di;
import 'package:glowgum_flutter/utils/shared_prefrences_helper.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await di.init();

  SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
      statusBarColor: colorPrimaryLight,
      statusBarBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.dark));

  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

  var lngId = await getLangId();
  var defaultLocale = lngId == 1 ? Locale('ar', 'EG') : Locale('en', 'US');

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en', 'US'), Locale('ar', 'EG')],
      startLocale: defaultLocale ,
      path: 'assets/translations', // Path to your JSON files
      fallbackLocale:  defaultLocale,
      child: DentalApp(),
    ),
  );

}
