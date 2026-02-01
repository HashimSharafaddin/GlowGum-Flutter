import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

List<BoxShadow> getShadow(Color color) {
  return [
    BoxShadow(
      blurStyle: BlurStyle.normal,
      color: color.withOpacity(0.35),
      offset: const Offset(0, 4),
      blurRadius: 12,
      spreadRadius: 0,
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      offset: const Offset(0, 2),
      blurRadius: 6,
      spreadRadius: 0,
    ),
  ];
}

List<BoxShadow> getSoftShadow() {
  return [
    BoxShadow(
      color: Colors.black.withOpacity(0.06),
      offset: const Offset(0, 2),
      blurRadius: 8,
      spreadRadius: 0,
    ),
  ];
}

List<BoxShadow> getCardShadow() {
  return [
    BoxShadow(
      color: Colors.black.withOpacity(0.06),
      offset: const Offset(0, 2),
      blurRadius: 10,
      spreadRadius: 0,
    ),
    BoxShadow(
      color: Colors.black.withOpacity(0.03),
      offset: const Offset(0, 4),
      blurRadius: 16,
      spreadRadius: 0,
    ),
  ];
}

List<BoxShadow> getBottomNavShadow() {
  return [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 12,
      offset: const Offset(0, -2),
      spreadRadius: 0,
    ),
  ];
}


