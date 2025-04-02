

import 'package:glowgum_flutter/config/app_dimensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../config/theme/gen/assets.gen.dart';

class ScreenBackgroundCurved extends StatelessWidget {

  bool topLeft;
  bool bottomLeft;
  bool bottomRight;


  ScreenBackgroundCurved({this.topLeft = false, this.bottomLeft  = false, this.bottomRight  = false});


  @override
  Widget build(BuildContext context) {
    return
      Container(
        width: double.infinity,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child:
          // Stack(
          //   children: [

              Column(
                children: [


                  Flexible(
                    child: Row(
                      children: [

                        topLeft?


                            Container(
                              // width: AppDimensions.getWidth(context, 30),
                              child: Image.asset(ProjectAssets.img.bgTopLeft.path),
                            )




                            :Container(),
                        Flexible(child: Container()

                        )
                      ],
                    ),
                  ),


                  Spacer(),

                  Flexible(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                    
                        bottomLeft? Image.asset(ProjectAssets.img.bgBottomLeft.path):Container(),
                    
                    
                        // Image.asset(ProjectAssets.img.bgBottomLeft.path),
                        Expanded(child: Container()),
                    
                        bottomRight? Image.asset(ProjectAssets.img.bgBottomRight.path):Container(),
                    
                        // Image.asset(ProjectAssets.img.bgBottomRight.path,)
                      ],
                    ),
                  ),


                ],
              ),
          //   ],
          // )

      ),
    );
  }

}