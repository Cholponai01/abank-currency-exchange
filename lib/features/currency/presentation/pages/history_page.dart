import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/abank_app_bar.dart';
import '../../../../core/widgets/app_error_view.dart';
import '../../../../core/widgets/app_loading_view.dart';
import '../cubit/history_cubit.dart';
import '../states/history_state.dart';
import '../widgets/tab_keep_alive_wrapper.dart';

@RoutePage()
class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    return TabKeepAliveWrapper(
      child: Scaffold(
        appBar: AbankAppBar(
          title: AppStrings.historyTitle,
          showLogo: false,
          actions: [
            BlocBuilder<HistoryCubit, HistoryState>(
              builder: (context, state) {
                if (state is! HistorySuccess || state.items.isEmpty) {
                  return const SizedBox.shrink();
                }

                return IconButton(
                  tooltip: AppStrings.historyClear,
                  onPressed: () => _confirmClear(context),
                  icon: const Icon(Icons.delete_outline),
                );
              },
            ),
          ],
        ),
        body: BlocBuilder<HistoryCubit, HistoryState>(
          builder: (context, state) {
            return switch (state) {
              HistoryInitial() => const AppLoadingView(),
              HistoryLoading() => const AppLoadingView(),
              HistoryError(:final message) => AppErrorView(
                  message: message,
                  onRetry: () => context.read<HistoryCubit>().loadHistory(),
                ),
              HistorySuccess(:final items) when items.isEmpty => const Center(
                  child: Text(AppStrings.historyEmpty),
                ),
              HistorySuccess(:final items) => RefreshIndicator(
                  onRefresh: () => context.read<HistoryCubit>().loadHistory(),
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(AppSpacing.md),
                    itemCount: items.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(height: AppSpacing.sm),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return Card(
                        child: ListTile(
                          title: Text(
                            '${CurrencyFormatter.formatWithCode(item.sourceAmount, item.sourceCurrency)} → ${CurrencyFormatter.formatWithCode(item.targetAmount, item.targetCurrency)}',
                          ),
                          subtitle: Text(
                            CurrencyFormatter.formatDate(item.timestamp),
                          ),
                          leading: const Icon(Icons.history),
                        ),
                      );
                    },
                  ),
                ),
            };
          },
        ),
      ),
    );
  }

  Future<void> _confirmClear(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text(AppStrings.historyClear),
        content: const Text(AppStrings.historyClearConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text(AppStrings.historyCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text(AppStrings.historyConfirm),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await context.read<HistoryCubit>().clearHistory();
    }
  }
}
