
class HistoryModel {

  String? id;
  String? reportText;
  String? reportTextEng;
  String? isHealthy;
  String? imagePath;
  String? date;
  String? time;
// reportDetections


  HistoryModel({
    this.id,
    this.reportText,
    this.reportTextEng,
    this.isHealthy,
    this.imagePath,
    this.date,
    this.time,
  });


  factory HistoryModel.fromJson(Map<String, dynamic> json,) {

    return HistoryModel(
      id: json['id'],
      reportText: json['reportText'],
      reportTextEng: json['reportTextEng'] ?? '',
      isHealthy:  json['isHealthy'] ?? '1',
      imagePath: json['imagePath'] ?? '',
      date: json['date'] ?? "",
      time: json['time'],
    );
  }

}