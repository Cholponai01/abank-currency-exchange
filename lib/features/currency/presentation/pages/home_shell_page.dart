import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../injection/injection.dart';
import '../../../../router/app_router.dart';
import '../cubit/converter_cubit.dart';
import '../cubit/exchange_rates_cubit.dart';
import '../cubit/history_cubit.dart';
import '../states/exchange_rates_state.dart';
import '../states/history_state.dart';

@RoutePage()
class HomeShellPage extends StatefulWidget {
  const HomeShellPage({super.key});

  @override
  State<HomeShellPage> createState() => _HomeShellPageState();
}

class _HomeShellPageState extends State<HomeShellPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ratesCubit = getIt<ExchangeRatesCubit>();
      if (ratesCubit.state is ExchangeRatesInitial) {
        ratesCubit.loadRates();
      }

      final historyCubit = getIt<HistoryCubit>();
      if (historyCubit.state is HistoryInitial) {
        historyCubit.loadHistory();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: getIt<ExchangeRatesCubit>()),
        BlocProvider.value(value: getIt<ConverterCubit>()),
        BlocProvider.value(value: getIt<HistoryCubit>()),
      ],
      child: AutoTabsScaffold(
        lazyLoad: false,
        routes: const [
          ExchangeRatesRoute(),
          ConverterRoute(),
          HistoryRoute(),
        ],
        bottomNavigationBuilder: (_, tabsRouter) {
          return NavigationBar(
            selectedIndex: tabsRouter.activeIndex,
            onDestinationSelected: (index) {
              tabsRouter.setActiveIndex(index);
              if (index == 2) {
                getIt<HistoryCubit>().refreshHistory();
              }
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.currency_exchange_outlined),
                selectedIcon: Icon(Icons.currency_exchange),
                label: AppStrings.navRates,
              ),
              NavigationDestination(
                icon: Icon(Icons.swap_horiz_outlined),
                selectedIcon: Icon(Icons.swap_horiz),
                label: AppStrings.navConverter,
              ),
              NavigationDestination(
                icon: Icon(Icons.history_outlined),
                selectedIcon: Icon(Icons.history),
                label: AppStrings.navHistory,
              ),
            ],
          );
        },
      ),
    );
  }
}
