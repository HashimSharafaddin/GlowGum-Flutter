import 'package:glowgum_flutter/domain/models/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../injection_container.dart' as di;




const String isArabic = 'isArabic';
const String isFirstOpenPref = 'isFirstOpenPref';
const String isUserLoggedInPref = 'isUserLoggedInPref';


const String userEmailPref = 'userEmailPref';
const String userIDPref = 'userIDPref';
const String userFNamePref = 'userFNamePref';
const String userLNamePref = 'userLNamePref';
const String userMobilePref = 'userMobilePref';



Future<int> getLangId() async {
  SharedPreferences prefs = di.locator();
  bool isAr =  prefs.getBool(isArabic) ?? false;
  return isAr ? 1 : 2;
}





saveUser(User model){
  deleteExistUser();
  SharedPreferences prefs = di.locator();
  prefs.setString(userIDPref, model.userId);
  prefs.setString(userFNamePref, model.username!);
  prefs.setString(userLNamePref, model.name!);
  prefs.setString(userMobilePref, model.mobile!);
  prefs.setString(userEmailPref, model.email!);
  prefs.setBool(isUserLoggedInPref, true);
}




User getUser(){

  SharedPreferences prefs = di.locator();
  var user = User(
    userId: prefs.getString(userIDPref)!,
    username: prefs.getString(userFNamePref)!,
    name: prefs.getString(userLNamePref)!,
    mobile: prefs.getString(userMobilePref)!,
    email: prefs.getString(userEmailPref)!,

  );
  return user;
}


deleteExistUser(){
  SharedPreferences prefs = di.locator();
  prefs.setString(userIDPref, '');
  prefs.setString(userFNamePref, '0');
  prefs.setBool(isUserLoggedInPref, false);
}


