import 'dart:async';
import 'package:auto_route/auto_route.dart';
import 'package:glowgum_flutter/presentation/screens/onboarding/onboarding_screen.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/screen_background_curved.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../config/app_dimensions.dart';
import '../../../../../../config/colors.dart';

import '../../../../../routes/app_router.dart';
import '../../../../config/theme/gen/assets.gen.dart';
import '../../../../utils/shared_prefrences_helper.dart';


@RoutePage()
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});


  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {

  SharedPreferences prefs = GetIt.instance();

  @override
  void initState() {
    super.initState();

    var isUserLoggedIn = prefs.getBool(isUserLoggedInPref) ?? false;
    var isFirstOpen = prefs.getBool(isFirstOpenPref) ?? true;
    Timer(const Duration(seconds: 2), () {
      if(!mounted) return;
      if (isUserLoggedIn) {
        context.pushRoute(const MainRoute());
      }
      else {
        if(isFirstOpen) context.pushRoute(OnboardingRoute()); // onboarding
        else context.pushRoute(const LoginRoute());
      }
    });

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorPrimaryLight,
      body: SafeArea(
        child: Stack(
          children: [
            const ScreenBackgroundCurved(bottomLeft: true),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: AppDimensions.getWidth(context, 38),
                      height: AppDimensions.getWidth(context, 38),
                      padding: const EdgeInsets.all(16),
                      child: Image.asset(ProjectAssets.img.logo.path),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: AppDimensions.getWidth(context, 52),
                      child: Image.asset(ProjectAssets.img.logoLabel.path),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
