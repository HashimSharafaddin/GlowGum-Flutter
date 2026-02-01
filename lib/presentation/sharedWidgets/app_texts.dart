import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppText extends StatelessWidget {
  final double size;
  final String? text;
  final Color color;
  final bool isBold;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;

  AppText({
    Key? key,
    this.size = 30,
    this.isBold = false,
    required this.text,
    this.color = Colors.black54,
    this.maxLines,
    this.overflow,
    this.textAlign,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text ?? '',
      maxLines: maxLines,
      overflow: overflow ?? TextOverflow.clip,
      textAlign: textAlign,
      style: TextStyle(
        color: color,
        fontSize: size,
        fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
        fontFamily: 'Cairo',
        letterSpacing: 0.2,
        height: 1.35,
      ),
    );
  }
}