
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trading_app_021/core/theme/app_text_styles.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/money_utils.dart';
import '../viewmodels/holdings_viewmodel.dart';
import '../widgets/holding_tile.dart';

class HoldingsScreen extends StatelessWidget {
  const HoldingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HoldingsViewModel());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title:  Text('My Holdings', style: AppTextStyles.heading,),
      ),
      body: Obx(() {

        if (controller.holdings.isEmpty) {
          return const Center(
            child: Text(
              'No holdings yet.\nBuy stocks to see your portfolio.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.secondaryText,
                fontSize: 15,
              ),
            ),
          );
        }

        return Column(
          children: [
            Card(
              margin: const EdgeInsets.all(16),
              color: AppColors.card,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total Investment',
                      style: TextStyle(
                        color: AppColors.secondaryText,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      MoneyUtils.format(controller.totalInvestment),
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Current Value',
                          style: TextStyle(
                            color: AppColors.secondaryText,
                          ),
                        ),
                        Text(
                          MoneyUtils.format(
                            controller.totalCurrentValue,
                          ),
                          style: const TextStyle(
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total P&L',
                          style: TextStyle(
                            color: AppColors.secondaryText,
                          ),
                        ),
                        Text(
                          '${controller.totalProfitLoss >= 0 ? '+' : ''}'
                          '${MoneyUtils.format(controller.totalProfitLoss)}',
                          style: TextStyle(
                            color: controller.totalProfitLoss >= 0
                                ? AppColors.profit
                                : AppColors.loss,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Text(
                    'Your Stocks',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  DropdownButton<String>(
                    value: controller.sortBy.value,
                    dropdownColor: AppColors.card,
                    underline: const SizedBox(),
                    items: const [
                      DropdownMenuItem(
                        value: 'value',
                        child: Text('Current Value'),
                      ),
                      DropdownMenuItem(
                        value: 'profit',
                        child: Text('P&L'),
                      ),
                      DropdownMenuItem(
                        value: 'symbol',
                        child: Text('Symbol'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        controller.changeSort(value);
                      }
                    },
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: controller.holdings.length,
                itemBuilder: (context, index) {
                  final holding = controller.holdings[index];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: HoldingTile(
                      holding: holding,
                      currentPricePaise:
                          controller.getCurrentPrice(holding.symbol),
                      currentValuePaise:
                          controller.currentValue(holding),
                      profitLossPaise:
                          controller.profitLoss(holding),
                      profitLossPercent:
                          controller.profitLossPercent(holding),
                    ),
                  );
                },
              ),
            ),
          ],
        );
      }),
    );
  }
}
