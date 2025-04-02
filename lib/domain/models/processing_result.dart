
class ProcessingResultModel {

  String? status;
  String? processed_image_url;
  String? statusReport;

  // detections -> []


  ProcessingResultModel({
    this.status,
    this.processed_image_url,
    this.statusReport,
  });


  factory ProcessingResultModel.fromJson(Map<String, dynamic> json,) {
    return ProcessingResultModel(
      status: json['status'] ?? '',
      processed_image_url: json['processed_image_url'] ?? '',
      statusReport: json['statusReport'] ?? '',
    );
  }

}