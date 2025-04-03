
class InformationModel {

  String? title;
  
  String? body;
  String? imgUrl;

  


  InformationModel({
    this.title,
    
    this.body,
    this.imgUrl,
    
  });


  factory InformationModel.fromJson(Map<String, dynamic> json,) {

    return InformationModel(
      title: json['title'],
      body:  json['body'] ?? '1',
      imgUrl: json['imgUrl'] ?? '',
    );
  }

}