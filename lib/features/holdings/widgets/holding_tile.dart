
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/money_utils.dart';
import '../../../data/models/holding_model.dart';

class HoldingTile extends StatelessWidget {
  const HoldingTile({
    super.key,
    required this.holding,
    required this.currentPricePaise,
    required this.currentValuePaise,
    required this.profitLossPaise,
    required this.profitLossPercent,
  });

  final HoldingModel holding;
  final int currentPricePaise;
  final int currentValuePaise;
  final int profitLossPaise;
  final double profitLossPercent;

  @override
  Widget build(BuildContext context) {
    final isProfit = profitLossPaise >= 0;

    return Card(
      color: AppColors.card,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      holding.symbol,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
                    Text(
                      holding.companyName,
                      style: const TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                Text(
                  MoneyUtils.format(currentValuePaise),
                  style: const TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Qty: ${holding.quantity}',
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                  ),
                ),
                Text(
                  'Avg: ${MoneyUtils.format(holding.averageCostPaise)}',
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                  ),
                ),
                Text(
                  'LTP: ${MoneyUtils.format(currentPricePaise)}',
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'P&L',
                  style: TextStyle(color: AppColors.secondaryText),
                ),
                Text(
                  '${isProfit ? '+' : ''}${MoneyUtils.format(profitLossPaise)} '
                  '(${profitLossPercent.toStringAsFixed(2)}%)',
                  style: TextStyle(
                    color: isProfit ? AppColors.profit : AppColors.loss,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
