abstract final class AppStrings {
  static const String appTitle = 'A Bank';
  static const String appTagline = 'Обмен';

  // Navigation
  static const String navRates = 'Курсы';
  static const String navConverter = 'Конвертер';
  static const String navHistory = 'История';

  // Exchange rates
  static const String ratesTitle = 'Курсы валют';
  static const String ratesHeroSubtitle =
      'Актуальные курсы KGS, USD, EUR и RUB';
  static const String ratesBaseLabel = 'Базовая валюта';
  static const String ratesUpdated = 'Обновлено';
  static const String ratesOffline = 'Офлайн — показаны сохранённые курсы';
  static const String ratesEmpty = 'Курсы недоступны';
  static const String ratesRetry = 'Повторить';
  static const String ratesPullToRefresh = 'Потяните вниз для обновления';

  // Converter
  static const String converterTitle = 'Конвертер валют';
  static const String converterFrom = 'Из';
  static const String converterTo = 'В';
  static const String converterAmount = 'Сумма';
  static const String converterResult = 'Сумма после конвертации';
  static const String converterSwap = 'Поменять валюты';
  static const String converterConvert = 'Конвертировать';
  static const String converterInvalidAmount =
      'Введите корректную сумму больше 0';
  static const String converterSameCurrency = 'Выберите разные валюты';
  static const String converterRatesUnavailable =
      'Курсы недоступны. Сначала откройте вкладку «Курсы».';

  // History
  static const String historyTitle = 'История конвертаций';
  static const String historyEmpty = 'Конвертаций пока нет';
  static const String historyClear = 'Очистить историю';
  static const String historyClearConfirm = 'Удалить всю историю конвертаций?';
  static const String historyCancel = 'Отмена';
  static const String historyConfirm = 'Очистить';

  // Common
  static const String loading = 'Загрузка…';
  static const String errorGeneric = 'Что-то пошло не так';
  static const String errorNoInternet = 'Нет подключения к интернету';
  static const String errorTimeout = 'Превышено время ожидания';
  static const String errorServer = 'Ошибка сервера';
  static const String errorInvalidResponse = 'Некорректный ответ сервера';
  static const String ok = 'ОК';
}
