import 'package:glowgum_flutter/config/app_dimensions.dart';
import 'package:flutter/widgets.dart';

import '../../config/theme/gen/assets.gen.dart';

class AppLogoHorizontal extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return
      Directionality(
          textDirection: TextDirection.ltr,
          child:
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [


              Container(
                width: AppDimensions.getWidth(context, 25),
                height: AppDimensions.getWidth(context, 25),
                child : Image.asset(ProjectAssets.img.logo.path),
              ),

            SizedBox(width: 5,),

            Container(
              width: AppDimensions.getWidth(context, 35),
              child : Image.asset(ProjectAssets.img.logoLabel.path),
            ),
              SizedBox(width: 15,),

            ],
        )

      );
  }

}