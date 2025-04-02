import 'package:glowgum_flutter/config/colors.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/app_logo_horizontal.dart';
import 'package:easy_localization/easy_localization.dart' as el ;

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../../config/app_dimensions.dart';
import '../../../config/strings.dart';
import '../../../config/theme/gen/assets.gen.dart';
import '../../sharedWidgets/screen_background_curved.dart';

class OnBoardingWidgetOne extends StatelessWidget {

   OnBoardingWidgetOne({ super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(

        children: [
          // Curved Background

          Container(
            height: AppDimensions.getHeight(context, 100),
            width: AppDimensions.getWidth(context, 100),
            color: colorPrimaryLight,
          ),


          ScreenBackgroundCurved(topLeft: true, bottomRight: true,),


          Container(

            child:
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [


                // Row(
                //   children: [
                //
                //
                //     Container(
                //       // width: AppDimensions.getWidth(context, 30),
                //       child: Image.asset(ProjectAssets.img.bgTopLeft.path),
                //     ),
                //
                //
                //  ,
                //
                //
                //   ],
                // ),


                Container(
                    margin: EdgeInsets.symmetric(
                        vertical: AppDimensions.getHeight(context, 3),
                        horizontal: AppDimensions.getWidth(context, 2)),
                    width: AppDimensions.getWidth(context, 92),
                    child: Image.asset(ProjectAssets.img.introImg1.path, fit: BoxFit.contain,)
                ),




                Container(
                    margin: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                    width: AppDimensions.getWidth(context, 25),
                    height: AppDimensions.getWidth(context, 25),
                    child : Image.asset(ProjectAssets.img.logo.path)),



                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    Padding(
                      padding: const EdgeInsetsDirectional.only(start: 20),
                      child:


                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [

                         Text(
                              Strings.onboardingTitle1.tr(),
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontFamily: 'Tajawal'),
                            ),

                          Container(
                            margin: EdgeInsets.symmetric(vertical: 5),
                            width: AppDimensions.getWidth(context, 25),
                            child : Image.asset(ProjectAssets.img.logoLabel.path),
                          ),

                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child:

                      Text(
                        Strings.onboardingBody1.tr(),
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Colors.black87, fontFamily: 'Tajawal'),
                      ),

                    ),

                    SizedBox(height:  AppDimensions.getHeight(context, 9)),

                  ],
                ),




              ],
            ),
          ),

        ],
      ),
    );
  }
}





