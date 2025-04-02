import 'dart:convert';
import 'package:glowgum_flutter/data/network/utils/request_obj.dart';
import 'package:glowgum_flutter/data/network/utils/result.dart';
import 'package:glowgum_flutter/utils/shared_prefrences_helper.dart';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../config/constants.dart';

import 'dart:io';

import '../../../config/strings.dart';
import '../client/dio_client.dart';
import 'base_response.dart';

class RequestManager {
  Api api;

  RequestManager._init(this.api);
  static RequestManager? instance;

  factory RequestManager({required Api api}) {
    instance = RequestManager._init(api);
    return instance!; // Return singleton instance
  }

  Future<BaseResponse> POST(String endPoint, RequestObj<dynamic> requestObj) async {
    BaseResponse object = BaseResponse(status: Status.Loading, result: Result(ErrMsg: '', ErrNo: 555));

    try {
      var response = await api.dio.post(endPoint, data: jsonEncode(requestObj.toJson()));

      if (response.statusCode == 200) {
        var response2 = response.data;
        var receivedData = response2['Data'];

        if (response2['Result'] != null) {
          var r = Result.fromJson(response2['Result']);

          if (r.ErrNo == 0) {
            object = BaseResponse(status: Status.Completed, myData: receivedData, result: r);
          }

          else { // ErrNo != 0
            object = BaseResponse(
              status: Status.Error,
              result: Result(
                  ErrMsg: ErrorMessages.getErrorMessage(r.ErrMsg, r.ErrNo).toString(),
                  ErrNo: r.ErrNo));
          }
        }
        else {
          object = BaseResponse(status: Status.Error, result: Result(ErrMsg: ErrorMessages.getErrorMessage('', 105).toString(), ErrNo: 105));
        }

      }
      else {// code != 200
        object = BaseResponse(status: Status.Error, result: Result(ErrMsg: response.statusMessage.toString(), ErrNo: response.statusCode!));
      }
    }

    on DioError catch (e, s)  {
      if (e.message.contains('Network is unreachable') ||
          e.message.contains('SocketException')) {
        object = BaseResponse(
            status: Status.Error,
            result: Result(
                ErrMsg: ErrorMessages.getErrorMessage(e.message, 14).toString(),
                ErrNo: 14));
      }
      else if (e.message.contains('time')) {
        object = BaseResponse(
            status: Status.Error,
            result: Result(ErrMsg: ErrorMessages.getErrorMessage(e.message, 522).toString(), ErrNo: 522));
      }
      else {
        var errMsg = e.response != null ? e.response!.statusMessage.toString() : "";
        var errNo = e.response != null ? e.response!.statusCode : 105;
        object = BaseResponse(status: Status.Error, result: Result(ErrMsg: ErrorMessages.getErrorMessage(errMsg, errNo!).toString(), ErrNo: errNo));
      }

    }

    return object;
  }


  Future<BaseResponse> uploadImage(
      String endPoint,
      File imageFile,
      String fileName,
      String userID,
      Map<String, dynamic> headersData) async {

    headersData['Content-Type'] = 'multipart/form-data';
    BaseResponse object = BaseResponse(status: Status.Loading, result: Result(ErrMsg: '', ErrNo: 555));

    try {

      final fileStream = imageFile.openRead();
      final length = await imageFile.length();
      final lngID = await getLangId();

      FormData formData = FormData.fromMap({
        'image': MultipartFile(
          fileStream,
          length,
          filename: fileName),
        'userId' : userID,
        'languageID' : lngID
      });

      var dio =  api.dio;

      var response = await dio.post(endPoint, data: formData, options: Options(
          contentType: "multipart/form-data",
          headers: headersData));

      if (response.statusCode == 200) {
        var response2 = response.data;

        if (response2['Result']['ErrNo'] == 0) {
          object = BaseResponse(
              status: Status.Completed,
              myData: response2['Data'],
              result: Result.fromJson(response2['Result']));
        }
        else { // ErrNo != 0
          var r = Result.fromJson(response2['Result']);
          object = BaseResponse(
              status: Status.Error,
              myData: null,
              result: Result(ErrMsg: ErrorMessages.getErrorMessage(r.ErrMsg, r.ErrNo).toString(), ErrNo: r.ErrNo));
        }
      }
      else { // statusCode != 200
        object = BaseResponse(
            status: Status.Error,
            myData: null,
            result: Result(
                ErrMsg: ErrorMessages.getErrorMessage(response.statusMessage.toString(), response.statusCode!).toString(),
                ErrNo: response.statusCode!)
            );
      }
    }
    on DioError catch (e, s) {
      if (e.message.contains('Network is unreachable') ||
          e.message.contains('SocketException')) {
        object = BaseResponse(
            status: Status.Error,
            myData: null,
            result: Result(ErrMsg: ErrorMessages.getErrorMessage(e.message, 14).toString(), ErrNo: 14));
      }
      else if (e.message.contains('time')) {
        object = BaseResponse(
            status: Status.Error,
            myData: null,
            result: Result(
                ErrMsg:
                    ErrorMessages.getErrorMessage(e.message, 522).toString(),
                ErrNo: 522));
      }
      else {
        var errMsg = e.response != null ? e.response!.statusMessage.toString() : "";
        var errNo = e.response != null ? e.response!.statusCode : 105;

        object = BaseResponse(
            status: Status.Error,
            myData: null,
            result: Result(ErrMsg: ErrorMessages.getErrorMessage(errMsg, errNo!).toString(), ErrNo: errNo)
         );
      }
    }

    return object;
  }
}

////////////////////////////////////////////////////////////////////////////////////////////////////

class ErrorMessages {
  static String? getErrorMessage(String errorMsg, int errorNo) {
    switch (errorNo) {
      case 1:return Strings.noData.tr();
      case 105:return 'Error occurred';
      case 522:return 'Time out';
      case 14:return  'No internet connection';
      default:return errorMsg;
    }
  }
}
