part of 'upload_image_bloc.dart';

sealed class UploadImageState extends Equatable {
  const UploadImageState();

  @override
  List<Object> get props => [];
}

final class UploadImageInitial extends UploadImageState {}



final class UploadScreenStarted extends UploadImageState {}





class IsDataLoading extends UploadImageState {
  final bool isLoading;
  const IsDataLoading({required this.isLoading});
}


class IsProcessError extends UploadImageState {

  final String error;
  IsProcessError({required this.error});


  @override
  String toString() => ' IsDataError { error: $error }';
}

final class ProcessSuccess extends UploadImageState {
  final ProcessingResultModel processingResult;
  ProcessSuccess({required this.processingResult});
}

