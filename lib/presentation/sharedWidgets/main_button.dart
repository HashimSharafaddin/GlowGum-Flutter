import 'package:flutter/material.dart';

import '../../config/colors.dart';

class MainButton extends StatelessWidget {
  final String? text;
  final VoidCallback onTap;
  final Widget? prefixWidget;
  final double? fontSize;
  final Widget? suffixWidget;
  final Color? color;
  final Color? textColor;

  MainButton({
    Key? key,
    required this.text,
    required this.onTap,
    this.fontSize = 16,
    this.prefixWidget,
    this.suffixWidget,
    this.color = colorPrimary,
    this.textColor = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Ink(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: (color ?? colorPrimary).withOpacity(0.35),
                  offset: const Offset(0, 4),
                  blurRadius: 10,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (prefixWidget != null) ...[prefixWidget!, const SizedBox(width: 10)],
                Flexible(
                  child: Text(
                    text ?? '',
                    style: TextStyle(
                      fontSize: fontSize,
                      color: textColor,
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (suffixWidget != null) ...[const SizedBox(width: 10), suffixWidget!],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
