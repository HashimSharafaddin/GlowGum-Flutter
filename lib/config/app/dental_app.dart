import 'package:glowgum_flutter/presentation/screens/uploadsHistory/bloc/history_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../injection_container.dart' as di;
import '../../presentation/screens/auth/bloc/auth_bloc.dart';
import '../../presentation/screens/uploadNewImage/bloc/upload_image_bloc.dart';
import '../../routes/app_router.dart';
import '../theme.dart';


class DentalApp extends StatefulWidget {

  const DentalApp({super.key});


  @override
  State<DentalApp> createState() => DentalAppState();
}

class DentalAppState extends State<DentalApp> {

  var appRouter = AppRouter();

  @override
  Widget build(BuildContext context)  {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => di.locator<AuthBloc>()),
          BlocProvider(create: (_) => di.locator<UploadImageBloc>()),
          BlocProvider(create: (_) => di.locator<HistoryBloc>()),
        ],
        child: MyApp()
    );
  }
}


class MyApp extends StatelessWidget {

  MyApp({super.key});

  final appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return
          MaterialApp.router(
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            debugShowCheckedModeBanner: false,
            title: 'Glow Gum',
            theme: AppTheme.themeData(context),
            routerDelegate: appRouter.delegate(),
            routeInformationParser: appRouter.defaultRouteParser(),
            routeInformationProvider: appRouter.routeInfoProvider(),

          );
      },
    );
  }
}
