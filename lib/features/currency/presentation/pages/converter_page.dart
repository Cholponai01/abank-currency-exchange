import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/abank_app_bar.dart';
import '../../../../core/widgets/currency_chip_selector.dart';
import '../cubit/converter_cubit.dart';
import '../states/converter_state.dart';
import '../widgets/tab_keep_alive_wrapper.dart';

@RoutePage()
class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  late final TextEditingController _amountController;

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _amountController.text = context.read<ConverterCubit>().state.amountInput;
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TabKeepAliveWrapper(
      child: Scaffold(
        appBar: const AbankAppBar(
          title: AppStrings.converterTitle,
          showLogo: false,
        ),
        body: BlocBuilder<ConverterCubit, ConverterState>(
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    AppStrings.converterFrom,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  CurrencyChipSelector(
                    selected: state.sourceCurrency,
                    exclude: state.targetCurrency,
                    onSelected: context
                        .read<ConverterCubit>()
                        .onSourceCurrencyChanged,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    AppStrings.converterTo,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  CurrencyChipSelector(
                    selected: state.targetCurrency,
                    exclude: state.sourceCurrency,
                    onSelected: context
                        .read<ConverterCubit>()
                        .onTargetCurrencyChanged,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  TextField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'^\d*[,.]?\d{0,4}'),
                      ),
                    ],
                    decoration: InputDecoration(
                      labelText: AppStrings.converterAmount,
                      suffixText: state.sourceCurrency.code,
                      errorText: state.validationMessage,
                    ),
                    onChanged: context.read<ConverterCubit>().onAmountChanged,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Center(
                    child: IconButton.filledTonal(
                      tooltip: AppStrings.converterSwap,
                      onPressed: () =>
                          context.read<ConverterCubit>().swapCurrencies(),
                      icon: const Icon(Icons.swap_vert),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: AppStrings.converterResult,
                      suffixText: state.targetCurrency.code,
                      errorText: state.errorMessage,
                    ),
                    child: Row(
                      children: [
                        if (state.isConverting) ...[
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                        ],
                        Expanded(
                          child: Text(
                            state.convertedAmount.isEmpty
                                ? '—'
                                : state.convertedAmount,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  FilledButton(
                    onPressed: state.isConverting
                        ? null
                        : () => context.read<ConverterCubit>().convert(),
                    child: const Text(AppStrings.converterConvert),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
