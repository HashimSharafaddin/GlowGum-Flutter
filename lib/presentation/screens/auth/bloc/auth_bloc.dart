import 'package:bloc/bloc.dart';
import 'package:glowgum_flutter/data/network/utils/request_obj.dart';
import 'package:glowgum_flutter/domain/models/user.dart';
import 'package:glowgum_flutter/domain/request/main_request.dart';
import 'package:glowgum_flutter/domain/response/login_response.dart';
import 'package:glowgum_flutter/utils/shared_prefrences_helper.dart';
import 'package:equatable/equatable.dart';
import 'package:glowgum_flutter/data/network/utils/api_callBack.dart';
import 'package:glowgum_flutter/domain/repository/app_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {


  final AppRepository repository;

  AuthBloc({required this.repository}):super(AuthInitial()) {on<AuthEvent>(_mapAuthEventToState);}

  AuthState get initialState => AuthInitial();



  _mapAuthEventToState(AuthEvent event, Emitter<AuthState> state) async {


    if(event is RegisterNewUserEvent){

      Map<String, dynamic> myFields = {
        'mobile': event.mobile,
        'email': event.email,
        'first_name': event.firstName,
        'last_name': event.lastName,
        'password': event.password};
      var request = MainRequest(body: myFields);

      emit(AuthLoading(isLoading: true));

      await repository.registerUser(RequestObj(value: request), callBack: ApiCallBack<LoginResponse>(
          onSuccess: (response)  {
            emit(AuthLoading(isLoading: false));
            emit(UserRegisteredSuccessful(userModel: response.users!));
          },
          onError: (result)  {
            emit(AuthLoading(isLoading: false));
            emit(UserAuthenticationError(error: result.ErrMsg.toString()));
          })
      );

    }

    if(event is LoginUserEvent){

      var request = MainRequest(body: {'username': event.email, 'password': event.password} );
      emit(AuthLoading(isLoading: true));
      await repository.checkLogin(RequestObj(value: request), callBack: ApiCallBack<LoginResponse>(
          onSuccess: (response)  {
            emit(AuthLoading(isLoading: false));
            emit(UserLoginSuccessful(userModel: response.users!));
          },
          onError: (result)  {
            emit(AuthLoading(isLoading: false));
            emit(UserAuthenticationError(error: result.ErrMsg.toString()));
          })
      );
    }

    if(event is EditUserDataEvent){

      var uId = getUser().userId;

      Map<String, dynamic> myFields = {
        'mobile': event.mobile,
        'email': event.email,
        'first_name': event.firstName,
        'last_name': event.lastName,
        'userId': uId,
      };

      if(event.password!.isNotEmpty) myFields['current_password'] = event.password;
      if(event.newPassword!.isNotEmpty) myFields['new_password'] = event.newPassword;

      var request = MainRequest(body: myFields);
      emit(AuthLoading(isLoading: true));

      await repository.editUserInfo(RequestObj(value: request), callBack: ApiCallBack<LoginResponse>(
          onSuccess: (response)  {
            emit(AuthLoading(isLoading: false));
            emit(UserRegisteredSuccessful(userModel: response.users!));
          },
          onError: (result)  {
            emit(AuthLoading(isLoading: false));
            emit(UserAuthenticationError(error: result.ErrMsg.toString()));
          })
      );

    }



  }


}
