part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object> get props => [];
}



class RegisterNewUserEvent extends AuthEvent {

  final String email;
  final String mobile;
  final String firstName;
  final String lastName;
  final String password;

  const RegisterNewUserEvent({required this.email, required this.mobile,  required this.firstName,
    required this.lastName, required this.password });
}




class LoginUserEvent extends AuthEvent {

  final String email;
  final String password;
  const LoginUserEvent({required this.email, required this.password });
}



class EditUserDataEvent extends AuthEvent {

  final String? email;
  final String? mobile;
  final String? firstName;
  final String? lastName;
  final String? password;
  final String? newPassword;

  const EditUserDataEvent({ this.email,  this.mobile,   this.firstName, this.lastName, this.password , this.newPassword });
}
