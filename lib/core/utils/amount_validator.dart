import '../constants/app_constants.dart';
import '../constants/app_strings.dart';
import '../errors/failures.dart';

abstract final class AmountValidator {
  static ValidationFailure? validate(String input) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) {
      return const ValidationFailure(AppStrings.converterInvalidAmount);
    }

    final normalized = trimmed.replaceAll(',', '.');
    final amount = double.tryParse(normalized);
    if (amount == null || amount <= 0) {
      return const ValidationFailure(AppStrings.converterInvalidAmount);
    }

    if (amount > AppConstants.maxConversionAmount) {
      return const ValidationFailure(AppStrings.converterInvalidAmount);
    }

    return null;
  }

  static double? parse(String input) {
    final failure = validate(input);
    if (failure != null) {
      return null;
    }
    return double.parse(input.trim().replaceAll(',', '.'));
  }
}
