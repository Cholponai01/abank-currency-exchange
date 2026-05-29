import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/abank_app_bar.dart';
import '../../../../core/widgets/app_error_view.dart';
import '../../../../core/widgets/app_loading_view.dart';
import '../../../../core/widgets/currency_chip_selector.dart';
import '../../domain/entities/currency_code.dart';
import '../cubit/exchange_rates_cubit.dart';
import '../states/exchange_rates_state.dart';
import '../widgets/rates_list_section.dart';
import '../widgets/tab_keep_alive_wrapper.dart';

@RoutePage()
class ExchangeRatesPage extends StatefulWidget {
  const ExchangeRatesPage({super.key});

  @override
  State<ExchangeRatesPage> createState() => _ExchangeRatesPageState();
}

class _ExchangeRatesPageState extends State<ExchangeRatesPage> {
  @override
  Widget build(BuildContext context) {
    return TabKeepAliveWrapper(
      child: Scaffold(
        appBar: const AbankAppBar(title: AppStrings.ratesTitle, showLogo: false),
        body: BlocBuilder<ExchangeRatesCubit, ExchangeRatesState>(
          builder: (context, state) {
            return switch (state) {
              ExchangeRatesInitial() => const AppLoadingView(),
              ExchangeRatesLoading() => const AppLoadingView(),
              ExchangeRatesSuccess() => _RatesContent(
                  state: state,
                  onRefresh: () =>
                      context.read<ExchangeRatesCubit>().refresh(),
                  onBaseChanged: (currency) => context
                      .read<ExchangeRatesCubit>()
                      .changeBaseCurrency(currency),
                ),
              ExchangeRatesError(:final message) => AppErrorView(
                  message: message,
                  onRetry: () => context.read<ExchangeRatesCubit>().retry(),
                ),
            };
          },
        ),
      ),
    );
  }
}

class _RatesContent extends StatelessWidget {
  const _RatesContent({
    required this.state,
    required this.onRefresh,
    required this.onBaseChanged,
  });

  final ExchangeRatesSuccess state;
  final Future<void> Function() onRefresh;
  final ValueChanged<CurrencyCode> onBaseChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final snapshot = state.snapshot;

    return Stack(
      children: [
        RefreshIndicator(
          onRefresh: onRefresh,
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              const SliverToBoxAdapter(
                child: AbankHeroBanner(
                  title: AppStrings.ratesTitle,
                  subtitle: AppStrings.ratesHeroSubtitle,
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(AppSpacing.md),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    Text(
                      AppStrings.ratesBaseLabel,
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    CurrencyChipSelector(
                      selected: state.baseCurrency,
                      onSelected: onBaseChanged,
                    ),
                    if (snapshot != null && !state.isListLoading) ...[
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        '${AppStrings.ratesUpdated}: ${CurrencyFormatter.formatDate(snapshot.updatedAt)}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ]),
                ),
              ),
              RatesListSection(
                baseCurrency: state.baseCurrency,
                snapshot: snapshot,
                isListLoading: state.isListLoading,
                listError: state.listError,
                isRefreshing: state.isRefreshing,
              ),
              const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),
            ],
          ),
        ),
        if (state.isRefreshing)
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: LinearProgressIndicator(minHeight: 2),
          ),
      ],
    );
  }
}
