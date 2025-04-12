

import 'package:glowgum_flutter/config/app_dimensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../config/theme/gen/assets.gen.dart';

class ScreenBackgroundCurved extends StatelessWidget {

  final bool topLeft;
  final bool bottomLeft;
  final bool bottomRight;


  const ScreenBackgroundCurved({super.key, this.topLeft = false, this.bottomLeft  = false, this.bottomRight  = false});


  @override
  Widget build(BuildContext context) {
    return
      Container(
        width: double.infinity,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child:
              Column(
                children: [
                  Flexible(
                    child: Row(
                      children: [
                        topLeft? Image.asset(ProjectAssets.img.bgTopLeft.path) :Container(),
                        Flexible(child: Container())
                      ],
                    ),
                  ),

                  Spacer(),

                  Flexible(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        bottomLeft? Image.asset(ProjectAssets.img.bgBottomLeft.path):Container(),
                        Expanded(child: Container()),
                        bottomRight? Image.asset(ProjectAssets.img.bgBottomRight.path):Container(),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

}