import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import '../domain/models/information_model.dart';
import '../domain/models/processing_result.dart';
import '../presentation/screens/auth/views/login_screen.dart';
import '../presentation/screens/auth/views/register_screen.dart';
import '../presentation/screens/home/views/home_screen.dart';
import '../presentation/screens/informations/news_details_screen.dart';
import '../presentation/screens/main/views/main_screen.dart';
import '../presentation/screens/onboarding/onboarding_screen.dart';
import '../presentation/screens/processingResult/views/processing_result_screen.dart';
import '../presentation/screens/profile/profile_screen.dart';
import '../presentation/screens/splash/views/splash_screen.dart';
import '../presentation/screens/uploadNewImage/views/upload_image_screen.dart';
import '../presentation/screens/uploadsHistory/views/history_screen.dart';


part 'app_router.gr.dart';

@AutoRouterConfig()
class AppRouter extends _$AppRouter {




  AppRouter();

  @override
  List<AutoRoute> get routes => <AutoRoute>[


    CustomRoute(
      initial: true,
      path: '/splash',
      page: SplashRoute.page,
      keepHistory: false,
      durationInMilliseconds: 0,
      reverseDurationInMilliseconds: 1,
      transitionsBuilder: TransitionsBuilders.fadeIn,

    ),



    CustomRoute(
      initial: false,
      path: '/onboarding',
      page: OnboardingRoute.page,
      keepHistory: false,
      durationInMilliseconds: 0,
      reverseDurationInMilliseconds: 1,
      transitionsBuilder: TransitionsBuilders.fadeIn,

    ),


    CustomRoute(
      initial: false,
      path: '/register',
      page: RegisterRoute.page,
      keepHistory: false,
      durationInMilliseconds: 0,
      reverseDurationInMilliseconds: 1,
      transitionsBuilder: TransitionsBuilders.fadeIn,

    ),


    CustomRoute(
      initial: false,
      path: '/login',
      page: LoginRoute.page,
      keepHistory: false,
      durationInMilliseconds: 0,
      reverseDurationInMilliseconds: 1,
      transitionsBuilder: TransitionsBuilders.fadeIn,

    ),



    CustomRoute(
      initial: false,
      path: '/profile',
      page: ProfileRoute.page,
      keepHistory: false,
      durationInMilliseconds: 500,
      reverseDurationInMilliseconds: 500,
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),


    CustomRoute(
      initial: false,
      path: '/main',
      page: MainRoute.page,
      keepHistory: true,
      durationInMilliseconds: 500,
      reverseDurationInMilliseconds: 1,
      transitionsBuilder: TransitionsBuilders.fadeIn,
      children: [


        CustomRoute(
          initial: true,
          path: 'home',
          page: HomeRoute.page,
          keepHistory: false,
          durationInMilliseconds: 500,
          reverseDurationInMilliseconds: 500,
          transitionsBuilder: TransitionsBuilders.fadeIn,
        ),


        CustomRoute(
          initial: false,
          path: 'upload',
          page: UploadImageRoute.page,
          keepHistory: true,
          durationInMilliseconds: 100,
          reverseDurationInMilliseconds: 100,
          transitionsBuilder: TransitionsBuilders.fadeIn,
        ),

        CustomRoute(
          initial: false,
          path: 'history',
          page: HistoryRoute.page,
          keepHistory: false,
          durationInMilliseconds: 100,
          reverseDurationInMilliseconds: 100,
          transitionsBuilder: TransitionsBuilders.fadeIn,
        ),
      ]

    ),



    CustomRoute(
      initial: false,
      path: '/processingResult',
      page: ProcessingResultRoute.page,
      keepHistory: true,
      durationInMilliseconds: 500,
      reverseDurationInMilliseconds: 500,
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),


    CustomRoute(
      initial: false,
      path: '/infoDetails',
      page: NewsDetailsRoute.page,
      keepHistory: true,
      durationInMilliseconds: 500,
      reverseDurationInMilliseconds: 500,
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),







  ];
}
