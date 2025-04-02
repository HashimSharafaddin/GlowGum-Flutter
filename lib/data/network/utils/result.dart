import 'package:glowgum_flutter/data/network/utils/serializable.dart';

class Result implements Serializable {
  String ErrMsg;
  int ErrNo;

  Result({required this.ErrMsg, required this.ErrNo});

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      ErrMsg: json["ErrMsg"] ?? ''  ,
      ErrNo: json["ErrNo"] ?? json["ErrNo"] as int,
    );
  }

  @override
  Map<String, dynamic> toJson() => {
        "ErrMsg": this.ErrMsg,
        "ErrNo": this.ErrNo,
      };
}
