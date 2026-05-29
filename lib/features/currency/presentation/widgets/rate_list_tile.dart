import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/entities/currency_code.dart';

class RateListTile extends StatelessWidget {
  const RateListTile({
    super.key,
    required this.baseCurrency,
    required this.targetCurrency,
    required this.rate,
  });

  final CurrencyCode baseCurrency;
  final CurrencyCode targetCurrency;
  final double rate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.primaryGreen.withValues(alpha: 0.12),
          foregroundColor: AppColors.primaryGreen,
          child: Text(
            targetCurrency.code.substring(0, 1),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.primaryGreen,
            ),
          ),
        ),
        title: Text(
          targetCurrency.code,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          targetCurrency.label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        trailing: Text(
          '1 ${baseCurrency.code} = ${CurrencyFormatter.formatRate(rate)} ${targetCurrency.code}',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.primaryGreen,
          ),
          textAlign: TextAlign.end,
        ),
      ),
    );
  }
}
