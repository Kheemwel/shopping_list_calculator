import 'package:flutter/material.dart';
import 'package:shopping_list_calculator/core/theme/app_spacing.dart';
import 'package:shopping_list_calculator/shared/widgets/aesthetic_container.dart';

class BudgetSummaryBar extends StatelessWidget {
  final double budget;
  final double spent;
  final String currencyUnit;

  const BudgetSummaryBar({
    super.key,
    required this.budget,
    required this.spent,
    required this.currencyUnit,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final remaining = budget - spent;
    final isNegative = remaining < 0;

    return AestheticContainer(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      padding: const EdgeInsets.fromLTRB(
        kSpaceLG,
        kSpaceMD,
        kSpaceLG,
        kSpaceLG,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildColumn(
                theme,
                'Budget',
                '$currencyUnit ${budget.toStringAsFixed(2)}',
              ),
              _buildColumn(
                theme,
                'Spent',
                '$currencyUnit ${spent.toStringAsFixed(2)}',
                isSpent: true,
              ),
            ],
          ),
          const SizedBox(height: kSpaceLG),
          AestheticContainer(
            padding: const EdgeInsets.symmetric(
              horizontal: kSpaceLG,
              vertical: kSpaceMD,
            ),
            borderRadius: BorderRadius.circular(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    'Remaining',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: kSpaceSM),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        '$currencyUnit ${remaining.toStringAsFixed(2)}',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: isNegative
                              ? theme.colorScheme.error
                              : theme.colorScheme.primary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: kSpaceSM),
                    Text(
                      isNegative ? '⚠️' : '✨',
                      style: const TextStyle(fontSize: 20),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColumn(
    ThemeData theme,
    String label,
    String value, {
    bool isSpent = false,
  }) {
    return Column(
      crossAxisAlignment: isSpent
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
