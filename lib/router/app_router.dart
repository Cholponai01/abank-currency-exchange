import 'package:auto_route/auto_route.dart';

import '../features/currency/presentation/pages/converter_page.dart';
import '../features/currency/presentation/pages/exchange_rates_page.dart';
import '../features/currency/presentation/pages/history_page.dart';
import '../features/currency/presentation/pages/home_shell_page.dart';
import '../features/splash/presentation/pages/splash_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(page: SplashRoute.page, initial: true),
        AutoRoute(
          page: HomeShellRoute.page,
          children: [
            AutoRoute(page: ExchangeRatesRoute.page, initial: true),
            AutoRoute(page: ConverterRoute.page),
            AutoRoute(page: HistoryRoute.page),
          ],
        ),
      ];
}
