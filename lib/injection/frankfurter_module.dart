import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../core/constants/api_constants.dart';
import '../core/interceptors/error_interceptor.dart';
import '../core/interceptors/logging_interceptor.dart';

@module
abstract class FrankfurterModule {
  @lazySingleton
  @Named('frankfurter')
  Dio frankfurterDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.frankfurterBaseUrl,
        connectTimeout: ApiConstants.connectTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        sendTimeout: ApiConstants.sendTimeout,
        headers: {'Accept': 'application/json'},
      ),
    );

    dio.interceptors.addAll([
      LoggingInterceptor(),
      ErrorInterceptor(),
    ]);

    return dio;
  }
}
