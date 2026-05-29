import 'package:dio/dio.dart';

import '../constants/app_strings.dart';
import 'exceptions.dart';
import 'failures.dart';

abstract final class ErrorMapper {
  static Failure mapException(Object error) {
    return switch (error) {
      NetworkException(:final message) => NetworkFailure(message),
      TimeoutException(:final message) => TimeoutFailure(message),
      ServerException(:final message) => ServerFailure(message),
      ParseException(:final message) => ParseFailure(message),
      CacheException(:final message) => CacheFailure(message),
      DioException(type: DioExceptionType.connectionTimeout) ||
      DioException(type: DioExceptionType.sendTimeout) ||
      DioException(type: DioExceptionType.receiveTimeout) =>
        const TimeoutFailure(),
      DioException(type: DioExceptionType.connectionError) =>
        const NetworkFailure(),
      DioException(
        type: DioExceptionType.badResponse,
        response: final response?,
      ) when response.statusCode != null && response.statusCode! >= 500 =>
        const ServerFailure(),
      DioException(type: DioExceptionType.badResponse) =>
        const ParseFailure(),
      DioException(type: DioExceptionType.cancel) => const UnknownFailure(),
      _ => const UnknownFailure(AppStrings.errorGeneric),
    };
  }

  static AppException mapDioException(DioException error) {
    return switch (error.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout =>
        const TimeoutException(AppStrings.errorTimeout),
      DioExceptionType.connectionError =>
        const NetworkException(AppStrings.errorNoInternet),
      DioExceptionType.badResponse => _mapBadResponse(error),
      DioExceptionType.cancel => const ServerException('Request cancelled'),
      _ => const ServerException(AppStrings.errorGeneric),
    };
  }

  static AppException _mapBadResponse(DioException error) {
    final statusCode = error.response?.statusCode;
    if (statusCode != null && statusCode >= 500) {
      return const ServerException(AppStrings.errorServer);
    }
    return const ParseException(AppStrings.errorInvalidResponse);
  }
}
