import 'package:injectable/injectable.dart';

import '../../../../core/utils/typedefs.dart';
import '../entities/currency_code.dart';
import '../entities/exchange_rate.dart';
import '../repositories/exchange_rate_repository.dart';

@injectable
class GetExchangeRatesUseCase {
  const GetExchangeRatesUseCase(this._repository);

  final ExchangeRateRepository _repository;

  ResultFuture<ExchangeRateSnapshot> call({
    required CurrencyCode baseCurrency,
  }) {
    return _repository.getExchangeRates(baseCurrency: baseCurrency);
  }
}
