import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

List<BoxShadow> getShadow(Color color) {
  return [
    BoxShadow(
      blurStyle: BlurStyle.normal,
      color: color.withOpacity(0.5),
      offset: const Offset(0, 5),
      blurRadius: 5,
      spreadRadius: 1,
    ),
  ];
}



List<BoxShadow> getBottomNavShadow() {
  return [
    BoxShadow(
      color: Colors.grey.withOpacity(0.2),
      blurRadius: 5,
      spreadRadius: 1.5,
      offset: Offset(5, 0), // changes position of shadow
    ),
  ];
}


