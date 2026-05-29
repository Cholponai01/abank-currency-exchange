import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/error_mapper.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/connectivity_service.dart';
import '../../../../core/utils/typedefs.dart';
import '../../domain/entities/currency_code.dart';
import '../../domain/entities/exchange_rate.dart';
import '../../domain/repositories/exchange_rate_repository.dart';
import '../datasources/exchange_rate_remote_datasource.dart';
import '../mappers/exchange_rate_mapper.dart';

@LazySingleton(as: ExchangeRateRepository)
class ExchangeRateRepositoryImpl implements ExchangeRateRepository {
  ExchangeRateRepositoryImpl(
    this._remoteDataSource,
    this._connectivityService,
  );

  final ExchangeRateRemoteDataSource _remoteDataSource;
  final ConnectivityService _connectivityService;

  @override
  ResultFuture<ExchangeRateSnapshot> getExchangeRates({
    required CurrencyCode baseCurrency,
  }) async {
    final hasConnection = await _connectivityService.hasConnection();
    if (!hasConnection) {
      return const Left(NetworkFailure());
    }

    try {
      final snapshot = await _fetchRemote(baseCurrency);
      return Right(snapshot);
    } on DioException catch (error) {
      final appException = error.error;
      if (appException is AppException) {
        return Left(ErrorMapper.mapException(appException));
      }
      return Left(ErrorMapper.mapException(error));
    } on AppException catch (error) {
      return Left(ErrorMapper.mapException(error));
    } catch (error) {
      return Left(ErrorMapper.mapException(error));
    }
  }

  Future<ExchangeRateSnapshot> _fetchRemote(CurrencyCode baseCurrency) async {
    if (CurrencyCode.frankfurterSupported.contains(baseCurrency)) {
      try {
        final response = await _remoteDataSource.fetchFromFrankfurter(
          baseCurrency: baseCurrency,
        );
        final snapshot = ExchangeRateMapper.fromFrankfurter(response);
        if (_hasAllRequiredRates(snapshot)) {
          return snapshot;
        }
      } on AppException {
        // Fall through to Open ER API for missing currencies (KGS, RUB).
      }
    }

    final openErResponse = await _remoteDataSource.fetchFromOpenEr(
      baseCurrency: baseCurrency,
    );
    return ExchangeRateMapper.fromOpenEr(openErResponse);
  }

  bool _hasAllRequiredRates(ExchangeRateSnapshot snapshot) {
    final requiredTargets = CurrencyCode.values
        .where((code) => code != snapshot.baseCurrency)
        .toList();

    return requiredTargets.every(snapshot.rates.containsKey);
  }
}
