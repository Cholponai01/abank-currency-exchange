import '../../domain/entities/currency_code.dart';
import '../../domain/entities/exchange_rate.dart';
import '../models/frankfurter_response_model.dart';
import '../models/open_er_response_model.dart';

abstract final class ExchangeRateMapper {
  static ExchangeRateSnapshot fromFrankfurter(FrankfurterResponseModel model) {
    return _map(
      baseCode: model.base,
      rates: model.rates,
      updatedAt: DateTime.tryParse(model.date) ?? DateTime.now(),
    );
  }

  static ExchangeRateSnapshot fromOpenEr(OpenErResponseModel model) {
    return _map(
      baseCode: model.baseCode,
      rates: model.rates,
      updatedAt: DateTime.now(),
    );
  }

  static ExchangeRateSnapshot _map({
    required String baseCode,
    required Map<String, double> rates,
    required DateTime updatedAt,
  }) {
    final base = CurrencyCode.fromCode(baseCode);
    final filtered = <CurrencyCode, double>{};

    for (final target in CurrencyCode.values) {
      if (target == base) {
        continue;
      }
      final rate = rates[target.code];
      if (rate != null) {
        filtered[target] = rate;
      }
    }

    return ExchangeRateSnapshot(
      baseCurrency: base,
      rates: filtered,
      updatedAt: updatedAt,
    );
  }
}
