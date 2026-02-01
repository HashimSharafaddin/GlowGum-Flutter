import 'package:auto_route/auto_route.dart';
import 'package:glowgum_flutter/config/strings.dart';
import 'package:glowgum_flutter/presentation/screens/uploadNewImage/bloc/upload_image_bloc.dart';
import 'package:glowgum_flutter/routes/app_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../config/colors.dart';
import '../../../../config/constants.dart';
import '../../uploadsHistory/bloc/history_bloc.dart';


@RoutePage()
class MainScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return AutoTabsScaffold(
      backgroundColor: Colors.white,
      routes: const [
        HomeRoute(),
        UploadImageRoute(),
        HistoryRoute(),
      ],
        bottomNavigationBuilder: (_, tabsRouter) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: tabsRouter.activeIndex,
            selectedIconTheme: const IconThemeData(color: colorPrimaryDark, size: 26),
            unselectedIconTheme: IconThemeData(color: colorGrey.withOpacity(0.8), size: 24),
            selectedLabelStyle: const TextStyle(
              color: colorPrimaryDark,
              fontFamily: appFontFamily,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
            unselectedLabelStyle: const TextStyle(
              color: colorGrey,
              fontFamily: appFontFamily,
              fontSize: 12,
            ),
            selectedItemColor: colorPrimaryDark,
            unselectedItemColor: colorGrey,
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            backgroundColor: Colors.white,
            onTap: (value) {
              if (value == tabsRouter.activeIndex) return;
              tabsRouter.setActiveIndex(value);
              BlocProvider.of<UploadImageBloc>(context).add(const UploadScreenStartEvent());
              if (value == 0) {
                BlocProvider.of<HistoryBloc>(context).add(const HomeScreenStartEvent());
              } else if (value == 2) {
                BlocProvider.of<HistoryBloc>(context).add(const HistoryScreenStartEvent());
              }
            },
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.home_rounded),
                label: context.tr(Strings.main_screen),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.photo_camera_back_rounded),
                label: context.tr(Strings.diagnosis),
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.history_rounded),
                label: context.tr(Strings.prev_diagnosis),
              ),
            ],
          ),
        );
      },
    );
  }


}
