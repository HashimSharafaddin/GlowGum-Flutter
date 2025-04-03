import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';
import 'package:glowgum_flutter/data/network/utils/request_obj.dart';
import 'package:glowgum_flutter/domain/models/history.dart';
import 'package:glowgum_flutter/domain/request/main_request.dart';
import 'package:glowgum_flutter/domain/response/history_list_response.dart';
import 'package:equatable/equatable.dart';

import '../../../../data/network/utils/api_callBack.dart';
import '../../../../domain/models/information_model.dart';
import '../../../../domain/repository/app_repository.dart';
import '../../../../utils/shared_prefrences_helper.dart';

part 'history_event.dart';
part 'history_state.dart';

class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {

  final AppRepository repository;

  HistoryBloc({required this.repository}):super(HistoryInitial()) {on<HistoryEvent>(_mapHistoryEventToState);}

  HistoryState get initialState => HistoryInitial();


  _mapHistoryEventToState(HistoryEvent event, Emitter<HistoryState> state) async {
    if(event is HistoryScreenStartEvent){
      emit(HistoryScreenStarted());
    }

    if(event is HomeScreenStartEvent){

      List<InformationModel> infoList = await _loadInfoListFromAssets();
      emit(HomeScreenStarted());
      emit(InformationListSuccess(infoList: infoList));
    }


    if(event is GetDataFromServer){

      var user = getUser();
      var req = MainRequest(UserId: user.userId);


      emit(IsDataLoading(isLoading: true));

      await repository.getUploadsHistoryList(RequestObj(value: req),  callBack: ApiCallBack<HistoryListResponse>(
          onSuccess: (response)  {
            emit(IsDataLoading(isLoading: false));
            emit(GetHistoryListSuccess(historyList: response.historyList!));
          },
          onError: (result)  {
            emit(IsDataLoading(isLoading: false));
            emit(IsDataError(error: result.ErrMsg.toString()));
          })
      );

    }

    if(event is DeleteHistoryItemEvent){

      var user = getUser();
      Map<String, dynamic> myFields = {
        'historyId': event.historyId,
        'userId': user.userId,
      };
      var req = MainRequest(UserId: user.userId, body:  myFields);
      emit(IsDataLoading(isLoading: true));
      await repository.deleteHistoryItem(RequestObj(value: req),  callBack: ApiCallBack<String>(
          onSuccess: (response)  {
            emit(IsDataLoading(isLoading: false));
            emit(DeleteHistoryITemSuccess(message: response));
          },
          onError: (result)  {
            emit(IsDataLoading(isLoading: false));
            emit(IsDataError(error: result.ErrMsg.toString()));
          })
      );

    }
  }


  Future<List<InformationModel>> _loadInfoListFromAssets() async {

    var stringResponse = await readAssetsFile();
    var jsonResponse = json.decode(stringResponse!);
    List<InformationModel> infoList  = List.from(jsonResponse['infoListJson'])
        .map((item) => InformationModel?.fromJson(item))
        .toList();

    return infoList;
  }



  static Future<String?> readAssetsFile() async {
    try {
      final jsonString = await rootBundle.loadString('assets/data/information.json');
      return jsonString;
    }
    catch (e) {
      print('Error reading assets file: $e');
      return null;
    }
  }


}
