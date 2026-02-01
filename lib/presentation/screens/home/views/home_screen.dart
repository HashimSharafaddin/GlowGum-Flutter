import 'package:auto_route/auto_route.dart';
import 'package:glowgum_flutter/domain/models/user.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/app_logo_horizontal.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/app_texts.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/main_button.dart';
import 'package:glowgum_flutter/routes/app_router.dart';
import 'package:glowgum_flutter/utils/shared_prefrences_helper.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../config/app_dimensions.dart';
import '../../../../config/colors.dart';
import '../../../../config/constants.dart';
import '../../../../config/strings.dart';
import '../../../../config/theme/gen/assets.gen.dart';
import '../../../../domain/models/information_model.dart';
import '../../../../utils/common_themes.dart';
import '../../../sharedWidgets/screen_background_curved.dart';
import '../../uploadsHistory/bloc/history_bloc.dart';


@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {

   SharedPreferences preferences = GetIt.instance();
   User? userDataModel;

  @override
  void initState()  {
    super.initState();
    userDataModel = getUser();
    // userDataModel = User(userId: '1', name: 'name');
    BlocProvider.of<HistoryBloc>(context).add(const HomeScreenStartEvent());
  }

  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
          body:
          SafeArea(
              child:
              Stack(
                children: [
                  const ScreenBackgroundCurved(topLeft: true, bottomRight: true,),
                  _pageBody()
                ],
              )
        )
      );

  }



   List<InformationModel> infoList = [];


   _pageBody() {
     return BlocConsumer<HistoryBloc, HistoryState>(
       listener: (context, scrnState) async {
         if (scrnState is HomeScreenStarted) {
           userDataModel = getUser();
           // userDataModel = User(userId: '1', name: 'name');

         }
         if (scrnState is InformationListSuccess) {
           infoList.clear();
           infoList.addAll(scrnState.infoList);
         }
       },
       builder: (context, state) {
         return

           CustomScrollView(
             slivers: [
               SliverAppBar(
                 expandedHeight: 200,
                 pinned: true,
                 centerTitle: true,
                 title: Text(Strings.main_screen.tr()),

                 flexibleSpace: FlexibleSpaceBar(
                   centerTitle: false,
                   background:

                   Container(
                     padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                     color: colorPrimaryLight,
                     child:
                     Row(
                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                       crossAxisAlignment: CrossAxisAlignment.center,
                       children: [
                         SizedBox(
                             width: AppDimensions.getWidth(context, 25),
                             height: AppDimensions.getWidth(context, 25),
                             child : Image.asset(ProjectAssets.img.logo.path)),

                         _welcomeWidget(userDataModel!.name!),
                         Expanded(child: Container()),
                         _actionsWidget()
                       ],
                     ),
                   ),
                 ),
               ),

               SliverList(
                 delegate:
                 SliverChildBuilderDelegate(
                   childCount: infoList.length+1,
                   (context, index) {//build your list item here.
                     if (index == 0) {
                       return Padding(
                         padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                         child: AppText(
                           text: Strings.lblNews.tr(),
                           size: 20,
                           color: colorPrimaryDark,
                           isBold: true,
                         ),
                       );
                     }
                     else {// Build your list items here, adjusting the index
                       return
                         _informationItemWidget(infoList[index-1]);
                     }
                 },
                 ),
               ),
             ],
           );

       },
     );
   }



   _welcomeWidget(String userName){
    return
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 5,),
          AppText(text: Strings.welcomeBack.tr(), size: 25, color: colorPrimaryDark,),
          SizedBox(height: 5,),
          AppText(text: userName, size: 18, color: colorPrimaryDark,),
        ],
      );
  }


  _actionsWidget(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        const SizedBox(height: 28),
        _actionButton(
          icon: CupertinoIcons.person_crop_circle_fill,
          color: colorPrimary,
          onPressed: () => context.pushRoute(const ProfileRoute()),
        ),
        const SizedBox(height: 10),
        _actionButton(
          icon: Icons.language_rounded,
          color: colorGrey,
          onPressed: () => showLanguageChangeDialog(context),
        ),
        const SizedBox(height: 10),
        _actionButton(
          icon: Icons.logout_rounded,
          color: failedColor,
          onPressed: _logOut,
        ),
      ],
    );
  }

  Widget _actionButton({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.35),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(icon, size: 24, color: Colors.white),
        ),
      ),
    );
  }



  _informationItemWidget(InformationModel model){
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: getCardShadow(),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.router.push(NewsDetailsRoute(resultModel: model)),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: AppDimensions.getWidth(context, 22),
                    height: AppDimensions.getWidth(context, 22),
                    color: colorPrimaryLight.withOpacity(0.5),
                    child: Image.network(
                      model.imgUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Image.asset(ProjectAssets.img.logo.path),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: model.title,
                        size: 16,
                        color: colorPrimaryDark,
                        isBold: true,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios_rounded, size: 14, color: colorGrey),
              ],
            ),
          ),
        ),
      ),
    );
  }





   void showLanguageChangeDialog(BuildContext context) {

    SharedPreferences preferences = GetIt.instance();
    var isArabicLang = preferences.getBool(isArabic) ?? false;

    showDialog(
       context: context,
       builder: (BuildContext context) {
         return AlertDialog(
           title: Text(Strings.change_language.tr(), style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),), // Localized title
           content: Column(
             mainAxisSize: MainAxisSize.min,
             children: [
               ListTile(
                 title: languageWidget(Strings.english.tr(), !isArabicLang) ,
                 onTap: () {
                   Navigator.of(context).pop();
                   preferences.setBool(isArabic, false);
                   context.setLocale(Locale('en', 'US'));
                   setState(() {});
                 },
               ),
               ListTile(
                 title: languageWidget(Strings.arabic.tr(), isArabicLang) ,

                 onTap: () {
                   Navigator.of(context).pop();

                   preferences.setBool(isArabic, true);
                   context.setLocale(Locale('ar', 'EG'));
                   // Navigator.of(context).pop();
                   setState(() {});
                 },
               ),
               // Add more languages as needed
             ],
           ),
         );
       },
     );
   }


   languageWidget(String langName, bool selected){
     return Row(
       crossAxisAlignment: CrossAxisAlignment.center,
       children: [
         Text(langName, style: TextStyle(fontSize: 12)),
         Spacer(),
         Icon(Icons.check_circle, color: selected ?Colors.green:Colors.transparent),
       ],
     );
   }




   _logOut(){
    deleteExistUser();
    context.replaceRoute(LoginRoute());
   }

}
