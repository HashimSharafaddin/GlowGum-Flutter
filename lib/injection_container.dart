import 'package:glowgum_flutter/domain/repository/app_repository.dart';
import 'package:glowgum_flutter/presentation/screens/auth/bloc/auth_bloc.dart';
import 'package:glowgum_flutter/presentation/screens/uploadNewImage/bloc/upload_image_bloc.dart';
import 'package:glowgum_flutter/presentation/screens/uploadsHistory/bloc/history_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/network/client/dio_client.dart';
import 'data/network/utils/request_manager.dart';


final locator = GetIt.instance;
Future<void> init() async {

  final sharedPreferences = await SharedPreferences.getInstance();
  locator.registerLazySingleton(() => sharedPreferences);


  locator.registerLazySingleton(() => Api());
  locator.registerLazySingleton(() => RequestManager(api: locator()));
  locator.registerLazySingleton(() => AppRepository(requestManager: locator()));


  locator.registerLazySingleton(() => AuthBloc(repository: locator()));
  locator.registerLazySingleton(() => UploadImageBloc(repository: locator()));
  locator.registerLazySingleton(() => HistoryBloc(repository: locator()));




}
