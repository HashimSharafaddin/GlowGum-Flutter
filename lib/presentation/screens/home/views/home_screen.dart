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
                       return Padding(padding: const EdgeInsets.all(8.0),
                           child: AppText(text: Strings.lblNews.tr(), size: 20, color: Colors.black,));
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

          SizedBox(height: 30,),

          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color:  Colors.purple.shade100, borderRadius: BorderRadius.circular(15),),
            child: IconButton(
                padding:  EdgeInsets.zero,
                icon: Icon(CupertinoIcons.profile_circled, size:25, color: Colors.white,),
                onPressed: () { // open edit profile screen
                  context.pushRoute(const ProfileRoute());
                }
                ),
          ),



          SizedBox(height: 10,),


          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(15),),
            child: IconButton(
                padding:  EdgeInsets.zero,
                icon: Icon(Icons.language, size:25, color: Colors.white,),
                onPressed: () {  showLanguageChangeDialog(context); }),
          ),



          SizedBox(height: 10,),


          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: failedColor, borderRadius: BorderRadius.circular(15),),
            child: IconButton(
                padding:  EdgeInsets.zero,
                icon: Icon(Icons.logout, size:25, color: Colors.white,),
                onPressed: () {  _logOut(); }),
          ),

        ],
      );

  }



  _informationItemWidget(InformationModel model){
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15),),
      child: InkWell(
        onTap: () {
          context.router.push(NewsDetailsRoute(resultModel: model));
        },
        child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [


              Container(
                  width: AppDimensions.getWidth(context, 25),
                  height: AppDimensions.getWidth(context, 25),
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), boxShadow: getShadow(colorPrimaryLight.withOpacity(0.4))),
                  child :

                  Image.network(model.imgUrl!, fit: BoxFit.cover,
                    errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
                      return Image.asset(ProjectAssets.img.logo.path);
                    },
                  )

              ),



              // SizedBox(width: 30,),

              Padding(
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    AppText(text:  model.title, size: 16, color: Colors.black,),
                    SizedBox(height: 10,),


                    // Text(model.body!, style: TextStyle(color: Colors.black87, fontSize: 14 ,  ) , overflow: TextOverflow.ellipsis, maxLines: 1,)
                    //
                    //
                    //
                  ],
                ),
              )


            ],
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
