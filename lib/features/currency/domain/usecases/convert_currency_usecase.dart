import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/typedefs.dart';
import '../entities/conversion_result.dart';
import '../entities/currency_code.dart';
import '../entities/exchange_rate.dart';
import '../repositories/exchange_rate_repository.dart';

@injectable
class ConvertCurrencyUseCase {
  const ConvertCurrencyUseCase(this._repository);

  final ExchangeRateRepository _repository;

  ResultFuture<ConversionResult> call({
    required CurrencyCode sourceCurrency,
    required CurrencyCode targetCurrency,
    required double amount,
  }) async {
    if (sourceCurrency == targetCurrency) {
      return const Left(
        ValidationFailure(AppStrings.converterSameCurrency),
      );
    }

    final ratesResult = await _repository.getExchangeRates(
      baseCurrency: sourceCurrency,
    );

    return ratesResult.fold(
      Left.new,
      (snapshot) => _convert(snapshot, targetCurrency, amount),
    );
  }

  Either<Failure, ConversionResult> _convert(
    ExchangeRateSnapshot snapshot,
    CurrencyCode targetCurrency,
    double amount,
  ) {
    final rate = snapshot.rateFor(targetCurrency);
    if (rate == null) {
      return const Left(
        ValidationFailure(AppStrings.converterRatesUnavailable),
      );
    }

    final converted = _round(amount * rate);
    return Right(
      ConversionResult(
        sourceCurrency: snapshot.baseCurrency,
        targetCurrency: targetCurrency,
        sourceAmount: amount,
        targetAmount: converted,
        rate: rate,
      ),
    );
  }

  double _round(double value) {
    final factor = _pow10(AppConstants.maxDecimalPlaces);
    return (value * factor).round() / factor;
  }

  double _pow10(int exponent) {
    var result = 1.0;
    for (var i = 0; i < exponent; i++) {
      result *= 10;
    }
    return result;
  }
}
