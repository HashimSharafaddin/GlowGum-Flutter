import 'dart:io';
import 'package:glowgum_flutter/domain/models/processing_result.dart';
import 'package:glowgum_flutter/domain/request/main_request.dart';
import 'package:glowgum_flutter/domain/response/history_list_response.dart';

import '../../data/network/utils/api_callBack.dart';
import '../../data/network/utils/base_response.dart';
import '../../data/network/utils/end_points.dart';
import '../../data/network/utils/request_manager.dart';
import '../../data/network/utils/request_obj.dart';
import '../../data/network/utils/result.dart';
import '../response/login_response.dart';

class AppRepository {

  RequestManager requestManager;

  AppRepository({required this.requestManager});



  Future<void> registerUser(RequestObj<MainRequest> request, {ApiCallBack<LoginResponse>? callBack}) async {
    try {
      BaseResponse res = await requestManager.POST(EndPoints.register, request);
      if (res.status == Status.Completed) {
        var apiResponse1 = LoginResponse.fromJson(res.myData);
        callBack?.onSuccess(apiResponse1);
      }
      else if (res.status == Status.Error) {
        callBack?.onError(res.result);
      }
    }
    on Exception catch (e) {
      callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
    }
  }



  Future<void> checkLogin(RequestObj<MainRequest> request, {ApiCallBack<LoginResponse>? callBack}) async {
    try {
      BaseResponse res = await requestManager.POST(EndPoints.checkLogin, request);
      if (res.status == Status.Completed) {
        var apiResponse1 = LoginResponse.fromJson(res.myData);
        callBack?.onSuccess(apiResponse1);
      }
      else if (res.status == Status.Error) {
        callBack?.onError(res.result);
      }
    }
    on Exception catch (e) {
      callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
    }
  }


  Future<void> editUserInfo(RequestObj<MainRequest> request, {ApiCallBack<LoginResponse>? callBack}) async {
    try {
      BaseResponse res = await requestManager.POST(EndPoints.editUserData, request);
      if (res.status == Status.Completed) {
        var apiResponse1 = LoginResponse.fromJson(res.myData);
        callBack?.onSuccess(apiResponse1);
      }
      else if (res.status == Status.Error) {
        callBack?.onError(res.result);
      }
    }
    on Exception catch (e) {
      callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
    }
  }



  Future<void> uploadImage(File file, String fileName,  String userId, {ApiCallBack<ProcessingResultModel>? callBack}) async {
    try {
      Map<String, dynamic> headers = {};
      BaseResponse res = await requestManager.uploadImage(EndPoints.processImage, file, fileName, userId, headers);
      if (res.status == Status.Completed) {
        var apiResponse1 = ProcessingResultModel.fromJson(res.myData);

        callBack?.onSuccess(apiResponse1);
      }
      else if (res.status == Status.Error) {
        callBack?.onError(res.result);
      }
    } on Exception catch (e) {
      callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
    }
  }



  Future<void> getUploadsHistoryList(RequestObj<MainRequest> request, {ApiCallBack<HistoryListResponse>? callBack}) async {
    try {
      BaseResponse res = await requestManager.POST(EndPoints.getUploadsHistoryList, request);
      if (res.status == Status.Completed) {
        var apiResponse1 = HistoryListResponse.fromJson(res.myData);
        callBack?.onSuccess(apiResponse1);
      } else if (res.status == Status.Error) {
        callBack?.onError(res.result);
      }
    } on Exception catch (e) {
      callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
    }
  }




  Future<void> deleteHistoryItem(RequestObj<MainRequest> request, {ApiCallBack<String>? callBack}) async {
    try {
      BaseResponse res = await requestManager.POST(EndPoints.deleteHistoryItem, request);
      if (res.status == Status.Completed) {
        var apiResponse1 =  res.result;
        callBack?.onSuccess(apiResponse1.ErrMsg);
      } else if (res.status == Status.Error) {
        callBack?.onError(res.result);
      }
    } on Exception catch (e) {
      callBack?.onError(Result(ErrMsg: e.toString(), ErrNo: 77));
    }
  }



}