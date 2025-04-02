import '../models/user.dart';

class LoginResponse  {
  User? users;
  LoginResponse({required this.users});

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(users: json['user_data'] == null?null: User.fromJson(json['user_data']));
  }


}


