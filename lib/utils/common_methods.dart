import 'package:another_flushbar/flushbar.dart';
import 'package:glowgum_flutter/presentation/sharedWidgets/progress_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:intl/intl.dart' as intl;
import 'dart:io';

import '../config/colors.dart';


showProgressDialog(BuildContext  context, String title){
  showDialog(context: context,
      barrierDismissible: false,
      useSafeArea: true,
      builder: (context) {return ProgressDialog(title: title);});
}



class CommonMethods {




  static void showMySnackBar(BuildContext context, Text text) {

    if(Platform.isAndroid){
      showCustomSnackBar(context, text);
    }

    else if(Platform.isIOS){
      showCustomFluchbar(context, text.data!);
    }

  }


  static void showCustomSnackBar(BuildContext context, Text text) {
    ScaffoldMessenger.of(context).removeCurrentSnackBar();
    final scaffold = ScaffoldMessenger.of(context);
    scaffold.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
        duration: const Duration(seconds: 3),
        dismissDirection: DismissDirection.horizontal,
        showCloseIcon: true,
        closeIconColor: Colors.yellowAccent,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        content: text,
      ),
    );
  }


  static showCustomFluchbar(BuildContext context, String message) {
    Flushbar(
      message: message,
      icon: const Icon(Icons.error, size: 28.0, color: Colors.redAccent),
      margin: const EdgeInsets.all(6.0),
      flushbarStyle: FlushbarStyle.FLOATING,
      flushbarPosition: FlushbarPosition.TOP,
      textDirection: Directionality.of(context),
      borderRadius: BorderRadius.circular(12),
      duration: const Duration(seconds: 3),
      leftBarIndicatorColor: colorPrimary,
    ).show(context);
  }


}
