import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../constants/api_constants.dart';
import '../interceptors/error_interceptor.dart';
import '../interceptors/logging_interceptor.dart';

@lazySingleton
class DioClient {
  DioClient() : dio = _createDio();

  final Dio dio;

  static Dio _createDio() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        sendTimeout: ApiConstants.sendTimeout,
        headers: {'Accept': 'application/json'},
        validateStatus: (status) => status != null && status < 500,
      ),
    );

    dio.interceptors.addAll([
      LoggingInterceptor(),
      ErrorInterceptor(),
    ]);

    return dio;
  }
}

@module
abstract class NetworkModule {
  @lazySingleton
  Dio dio(DioClient client) => client.dio;
}
