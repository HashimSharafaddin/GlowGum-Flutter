
class User {

  String userId;
  String? mobile;
  String? username;
  String? name;
  String? email;



  User({
    required this.userId,
    this.mobile,
    this.username,
    this.name,
    this.email,
  });


  factory User.fromJson(Map<String, dynamic> json,) {

    return User(
      userId: json['id'],
      mobile: json['mobile'] ?? '',
      username:  json['username'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }

}