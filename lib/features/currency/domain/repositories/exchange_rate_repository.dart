import '../../../../core/utils/typedefs.dart';
import '../entities/currency_code.dart';
import '../entities/exchange_rate.dart';

abstract interface class ExchangeRateRepository {
  ResultFuture<ExchangeRateSnapshot> getExchangeRates({
    required CurrencyCode baseCurrency,
  });
}
