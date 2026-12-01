import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../../market/viewmodels/market_viewmodel.dart';

class StockPickerSheet extends StatelessWidget {
  final List<String> selectedSymbols;
  final Function(String) onStockSelected;

  const StockPickerSheet({
    super.key,
    required this.selectedSymbols,
    required this.onStockSelected,
  });

  @override
  Widget build(BuildContext context) {
    final marketController = Get.find<MarketViewModel>();

    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.secondaryText,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Add Stocks',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Select stocks for your watchlist',
            style: TextStyle(color: AppColors.secondaryText),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Obx(
              () => ListView.separated(
                itemCount: marketController.stocks.length,
                separatorBuilder: (_, __) =>
                    const Divider(color: AppColors.border),
                itemBuilder: (context, index) {
                  final stock = marketController.stocks[index];
                  final alreadyAdded =
                      selectedSymbols.contains(stock.symbol);

                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(stock.symbol),
                    subtitle: Text(stock.companyName),
                    trailing: IconButton(
                      onPressed: alreadyAdded
                          ? null
                          : () {
                              onStockSelected(stock.symbol);
                            },
                      icon: Icon(
                        alreadyAdded
                            ? Icons.check_circle
                            : Icons.add_circle_outline,
                        color: alreadyAdded
                            ? AppColors.primary
                            : AppColors.white,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}