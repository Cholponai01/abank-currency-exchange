import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/currency_code.dart';
import '../../domain/entities/exchange_rate.dart';
import 'rate_list_tile.dart';

class RatesListSection extends StatelessWidget {
  const RatesListSection({
    super.key,
    required this.baseCurrency,
    required this.snapshot,
    required this.isListLoading,
    required this.listError,
    this.isRefreshing = false,
  });

  final CurrencyCode baseCurrency;
  final ExchangeRateSnapshot? snapshot;
  final bool isListLoading;
  final String? listError;
  final bool isRefreshing;

  @override
  Widget build(BuildContext context) {
    if (isListLoading) {
      return const SliverToBoxAdapter(child: _RatesListLoader());
    }

    if (listError != null) {
      return SliverToBoxAdapter(
        child: _RatesListError(
          message: listError!,
        ),
      );
    }

    final rates = snapshot?.sortedRates ?? [];
    if (rates.isEmpty) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(child: Text(AppStrings.ratesEmpty)),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      sliver: SliverList.separated(
        itemCount: rates.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, index) {
          final entry = rates[index];
          return Opacity(
            opacity: isRefreshing ? 0.6 : 1,
            child: RateListTile(
              baseCurrency: baseCurrency,
              targetCurrency: entry.key,
              rate: entry.value,
            ),
          );
        },
      ),
    );
  }
}

class _RatesListLoader extends StatelessWidget {
  const _RatesListLoader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xl,
      ),
      child: SizedBox(
        height: 220,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: theme.colorScheme.primary),
              const SizedBox(height: AppSpacing.md),
              Text(
                AppStrings.loading,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RatesListError extends StatelessWidget {
  const _RatesListError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            children: [
              Icon(Icons.error_outline, color: theme.colorScheme.error, size: 40),
              const SizedBox(height: AppSpacing.sm),
              Text(
                message,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
