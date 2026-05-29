import 'package:equatable/equatable.dart';

import '../constants/app_strings.dart';

sealed class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class ServerFailure extends Failure {
  const ServerFailure([super.message = AppStrings.errorServer]);
}

final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = AppStrings.errorNoInternet]);
}

final class TimeoutFailure extends Failure {
  const TimeoutFailure([super.message = AppStrings.errorTimeout]);
}

final class CacheFailure extends Failure {
  const CacheFailure([super.message = AppStrings.errorGeneric]);
}

final class ParseFailure extends Failure {
  const ParseFailure([super.message = AppStrings.errorInvalidResponse]);
}

final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

final class UnknownFailure extends Failure {
  const UnknownFailure([super.message = AppStrings.errorGeneric]);
}
