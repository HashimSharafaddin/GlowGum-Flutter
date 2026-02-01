import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../config/theme/gen/assets.gen.dart';

class ScreenBackgroundCurved extends StatelessWidget {
  final bool topLeft;
  final bool bottomLeft;
  final bool bottomRight;

  const ScreenBackgroundCurved({
    super.key,
    this.topLeft = false,
    this.bottomLeft = false,
    this.bottomRight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (topLeft)
            Positioned(
              top: 0,
              left: 0,
              child: Image.asset(
                ProjectAssets.img.bgTopLeft.path,
                fit: BoxFit.contain,
                alignment: Alignment.topLeft,
              ),
            ),
          if (bottomLeft)
            Positioned(
              bottom: 0,
              left: 0,
              child: Image.asset(
                ProjectAssets.img.bgBottomLeft.path,
                fit: BoxFit.contain,
                alignment: Alignment.bottomLeft,
              ),
            ),
          if (bottomRight)
            Positioned(
              bottom: 0,
              right: 0,
              child: Image.asset(
                ProjectAssets.img.bgBottomRight.path,
                fit: BoxFit.contain,
                alignment: Alignment.bottomRight,
              ),
            ),
        ],
      ),
    );
  }
}