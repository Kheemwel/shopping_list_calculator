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
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      padding: const EdgeInsets.symmetric(
        horizontal: kSpaceLG,
        vertical: kSpaceMD,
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
              ),
            ],
          ),
          const SizedBox(height: kSpaceSM),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Remaining', style: theme.textTheme.titleMedium),
              Row(
                children: [
                  Text(
                    '$currencyUnit ${remaining.toStringAsFixed(2)}',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isNegative
                          ? theme.colorScheme.error
                          : theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: kSpaceSM),
                  Text(
                    isNegative ? '⚠️' : '✅',
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildColumn(ThemeData theme, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.labelMedium),
        Text(value, style: theme.textTheme.titleMedium),
      ],
    );
  }
}
