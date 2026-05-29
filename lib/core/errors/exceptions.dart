sealed class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => message;
}

final class ServerException extends AppException {
  const ServerException([super.message = 'Server error']);
}

final class NetworkException extends AppException {
  const NetworkException([super.message = 'No internet connection']);
}

final class TimeoutException extends AppException {
  const TimeoutException([super.message = 'Request timed out']);
}

final class CacheException extends AppException {
  const CacheException([super.message = 'Cache error']);
}

final class ParseException extends AppException {
  const ParseException([super.message = 'Invalid response']);
}
