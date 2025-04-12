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
import '../../uploadsHistory/bloc/history_bloc.dart';


@RoutePage()
class MainScreen extends StatelessWidget {

// StatefulWidget {
//   const MainScreen({super.key});
//
//
//   @override
//   MainScreenState createState() => MainScreenState();
// }
//
// class MainScreenState extends State<MainScreen> with SingleTickerProviderStateMixin {
//
//    SharedPreferences preferences = GetIt.instance();
//
//    @override
//    void didChangeDependencies() {
//      super.didChangeDependencies();
//      // This will be called when the locale changes (if the widget is a descendant
//      // of EasyLocalizationProvider). Update the label here.
//      setState(() {});
//    }
//
//
//   @override
//   void initState()  {
//     super.initState();
//   }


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
        return BottomNavigationBar(
          currentIndex: tabsRouter.activeIndex,
          selectedIconTheme: const IconThemeData(color: colorPrimaryDark),
          selectedLabelStyle: const TextStyle(color: colorPrimaryDark),
          selectedItemColor: colorPrimaryDark,
          onTap:(value) {

            if(value == tabsRouter.activeIndex){
              return;
            }

            tabsRouter.setActiveIndex(value);


            BlocProvider.of<UploadImageBloc>(context).add(const UploadScreenStartEvent());

            if(value==0){
              BlocProvider.of<HistoryBloc>(context).add(const HomeScreenStartEvent());
            }

            else if(value==2){
              BlocProvider.of<HistoryBloc>(context).add(const HistoryScreenStartEvent());
            }

          },

          items: [

            BottomNavigationBarItem(
              icon: const Icon(Icons.home),
              label: context.tr(Strings.main_screen)
            ),

            BottomNavigationBarItem(
                icon: const Icon(Icons.search),
                label: context.tr(Strings.diagnosis)

            ),

            BottomNavigationBarItem(
                icon: const Icon(Icons.history),
                label: context.tr(Strings.prev_diagnosis)
            ),
          ],
        );
      },
    );
  }


}
