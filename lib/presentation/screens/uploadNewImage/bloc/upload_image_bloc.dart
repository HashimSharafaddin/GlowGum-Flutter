import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:glowgum_flutter/domain/repository/app_repository.dart';
import 'package:glowgum_flutter/utils/shared_prefrences_helper.dart';
import 'package:equatable/equatable.dart';

import '../../../../data/network/utils/api_callBack.dart';
import '../../../../domain/models/processing_result.dart';

part 'upload_image_event.dart';
part 'upload_image_state.dart';

class UploadImageBloc extends Bloc<UploadImageEvent, UploadImageState> {

  final AppRepository repository;

  UploadImageBloc({required this.repository}):super(UploadImageInitial()) {on<UploadImageEvent>(_mapUploadEventToState);}

  UploadImageState get initialState => UploadImageInitial();



  _mapUploadEventToState(UploadImageEvent event, Emitter<UploadImageState> state) async {

    if(event is UploadScreenStartEvent){
      emit(UploadScreenStarted());
    }



    if(event is StartUploadEvent){


      var user = getUser();

      emit(IsDataLoading(isLoading: true));

      await repository.uploadImage(event.file, event.fileName, user.userId, callBack: ApiCallBack<ProcessingResultModel>(
      onSuccess: (response)  {
        emit(IsDataLoading(isLoading: false));
        emit(ProcessSuccess(processingResult: response));
      },
      onError: (result)  {
         emit(IsDataLoading(isLoading: false));
         emit(IsProcessError(error: result.ErrMsg.toString()));

      })
      );

    }
  }

}
