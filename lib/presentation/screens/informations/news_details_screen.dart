import 'package:auto_route/auto_route.dart';
import 'package:glowgum_flutter/config/constants.dart';
import 'package:glowgum_flutter/domain/models/information_model.dart';
import 'package:glowgum_flutter/domain/models/processing_result.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/app_texts.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../config/app_dimensions.dart';
import '../../../../config/colors.dart';
import '../../../../config/strings.dart';
import '../../../config/theme/gen/assets.gen.dart';
import '../../sharedWidgets/screen_background_curved.dart';


@RoutePage()
class NewsDetailsScreen extends StatefulWidget {

  final InformationModel? model;

  const NewsDetailsScreen({super.key, this.model});


  @override
  NewsDetailsScreenState createState() => NewsDetailsScreenState();
}

class NewsDetailsScreenState extends State<NewsDetailsScreen> with SingleTickerProviderStateMixin {

   SharedPreferences preferences = GetIt.instance();


  @override
  void initState()  {
    super.initState();
 
  }



  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
          appBar: AppBar(title: Text( Strings.lblNews.tr()),),
          body:
          SafeArea(
              child:
              Stack(
                children: [

                  ScreenBackgroundCurved(topLeft: true, bottomRight: true,),

                  Container(
                      alignment: Alignment.center,
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      width: double.infinity,
                      child: _pageBody()
                  ),
                ],
              )
        )
      );

  }




  _pageBody(){
          return
            ListView(
                children: [

                  widget.model == null ? Container():
                  Container(
                    width: double.infinity,
                    height: AppDimensions.getHeight(context, 35),
                    margin: EdgeInsets.all(10),
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child:
                    Image.network(widget.model!.imgUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
                      return Image.asset(ProjectAssets.img.logo.path);
                      },
                    )


                  ),


                  Container(
                    height: AppDimensions.getHeight(context, 33),
                    width: double.infinity,
                    margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10),),
                    child:
                    Column(

                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(text: widget.model!.title, size: 18, color: Colors.black,),

                        SizedBox(height: 5,),

                        Flexible(
                          child: SingleChildScrollView(scrollDirection: Axis.vertical,
                              child: AppText(text: widget.model!.body, size: 14,)
                          ),
                        ),
                      ],
                    ),
                  ),

                ]
            );

  }
}
