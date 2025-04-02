
part of 'upload_image_bloc.dart';


sealed class UploadImageEvent extends Equatable {
  const UploadImageEvent();
  @override
  List<Object> get props => [];
}


class UploadScreenStartEvent extends UploadImageEvent {
  const UploadScreenStartEvent();
}




class StartUploadEvent extends UploadImageEvent {
  final File file;
  final String fileName;
  final String? userId;
  const StartUploadEvent({required this.file, required this.fileName,  this.userId });
}
