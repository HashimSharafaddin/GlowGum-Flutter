import 'package:json_annotation/json_annotation.dart';

import '../../data/network/utils/serializable.dart';


class MainRequest implements Serializable {


  String? LanguageID;
  // String? branchNumber;
  String? UserId;
  Map<String, dynamic>? body;



  MainRequest({
     this.LanguageID,
    // this.branchNumber,
    this.UserId,
    this.body,


  });

  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {};


    if (LanguageID != null) json["languageID"] = LanguageID;
    if (UserId != null) json["userId"] = UserId;
    if (body != null) json["body"] = body;


    return json;
  }


}
