import 'package:dio/dio.dart';
import '../../../../config/constants.dart';


class Api {
  final Dio dio;
  Api._internal(this.dio); // Private constructor accepting Dio instance

  static Api? _instance; // Nullable singleton instance

  // Factory constructor with parameters
  factory Api() {
    Dio dio = createDio(); // Create Dio instance with provided parameters
    _instance = Api._internal(dio); // Initialize singleton instance
    return _instance!; // Return singleton instance
  }

  static Dio createDio() {
    // Function to create and configure Dio instance
    var dio = Dio(
      BaseOptions(
        baseUrl: serverURL,
        receiveTimeout: 2000000, // 60 seconds
        connectTimeout: 200000,
        sendTimeout: 2000000,
        receiveDataWhenStatusError: true,
        responseType: ResponseType.json,
        headers: {
          // 'Accept': '*/*',
          'Accept': 'application/json',

        },
      ),
    );

    dio.interceptors.addAll({
     LogInterceptor(requestBody: true, responseBody: true, request: true),
    });

    return dio;
  }
}

