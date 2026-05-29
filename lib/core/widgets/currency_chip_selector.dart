import 'package:flutter/material.dart';

import '../../features/currency/domain/entities/currency_code.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

class CurrencyChipSelector extends StatelessWidget {
  const CurrencyChipSelector({
    super.key,
    required this.selected,
    required this.onSelected,
    this.exclude,
  });

  final CurrencyCode selected;
  final ValueChanged<CurrencyCode> onSelected;
  final CurrencyCode? exclude;

  @override
  Widget build(BuildContext context) {
    final currencies = CurrencyCode.values
        .where((code) => code != exclude)
        .toList(growable: false);

    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: currencies.map((code) {
        final isSelected = code == selected;
        return FilterChip(
          label: Text(
            code.code,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : AppColors.textPrimary,
            ),
          ),
          selected: isSelected,
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selectedColor: AppColors.primaryGreen,
          backgroundColor: AppColors.surfaceWhite,
          side: BorderSide(
            color: isSelected ? AppColors.primaryGreen : AppColors.borderLight,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          onSelected: (_) => onSelected(code),
        );
      }).toList(growable: false),
    );
  }
}
