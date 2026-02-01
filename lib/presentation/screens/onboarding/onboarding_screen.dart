import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../config/colors.dart';
import '../../../config/app_dimensions.dart';
import '../../../config/theme/gen/assets.gen.dart';
import '../../../routes/app_router.dart';
import '../../../utils/shared_prefrences_helper.dart';
import 'onboarding_widget_one.dart';
import 'onboarding_widget_three.dart';
import 'onboarding_widget_two.dart';

import '../../../injection_container.dart' as di;



@RoutePage()
class OnboardingScreen extends StatefulWidget {
  OnboardingScreen({Key? key}) : super(key: key);

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();

}

class _OnboardingScreenState extends State<OnboardingScreen> {


  int selectedIndex =0;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
        Container (
          width: double.infinity,
            // alignment: Alignment.center,
            child: getCurrentOnBoardingWidget()
      ),
    );
  }





  Widget getCurrentOnBoardingWidget(){


    return


      Stack(
        
        children: [
          AnimatedOpacity(
              opacity: selectedIndex==2?1.0:00,
              duration: Duration(milliseconds: 500),
              child: OnBoardingWidgetThree(),
          ),


          AnimatedOpacity(
            opacity: selectedIndex==1?1.0:00,
            duration: Duration(milliseconds: 500),
            child: OnBoardingWidgetTwo(),
          ),



          AnimatedOpacity(
            opacity: selectedIndex==0?1.0:00,
            duration: Duration(milliseconds: 500),
            child: OnBoardingWidgetOne(),
          ),







            Positioned.directional(
              textDirection: TextDirection.rtl,
              bottom: AppDimensions.getHeight(context, 8),
              end: 0,
              start: 0,
              child: Center(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {
                      if (selectedIndex == 2) {
                        SharedPreferences prefs = di.locator();
                        prefs.setBool(isFirstOpenPref, false);
                        context.pushRoute(const LoginRoute());
                      } else {
                        selectedIndex++;
                        setState(() {});
                      }
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Ink(
                      child: Container(
                        width: AppDimensions.getWidth(context, 30),
                        height: AppDimensions.getWidth(context, 30),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: AssetImage(ProjectAssets.img.btnNex2t.path),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
  }



  _indicators(){

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          buildIndicator(selectedIndex==0),
          buildIndicator(selectedIndex==1),
          buildIndicator(selectedIndex==2),
        ],

      ),
    );

  }




  Widget buildIndicator (bool isSelected){
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5),
      child: Container(
        height: isSelected ?15 :10,
        width: isSelected ?15 :10,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: isSelected ? colorPrimary : textColor2,
        ),
      ),
    );
  }





}
