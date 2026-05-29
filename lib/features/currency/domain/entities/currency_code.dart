enum CurrencyCode {
  kgs('KGS', 'Кыргызский сом'),
  usd('USD', 'Доллар США'),
  eur('EUR', 'Евро'),
  rub('RUB', 'Российский рубль');

  const CurrencyCode(this.code, this.label);

  final String code;
  final String label;

  static CurrencyCode fromCode(String code) {
    return CurrencyCode.values.firstWhere(
      (currency) => currency.code == code.toUpperCase(),
      orElse: () => CurrencyCode.usd,
    );
  }

  static const List<String> supportedApiCodes = ['KGS', 'USD', 'EUR', 'RUB'];

  static const Set<CurrencyCode> frankfurterSupported = {
    CurrencyCode.usd,
    CurrencyCode.eur,
  };
}
