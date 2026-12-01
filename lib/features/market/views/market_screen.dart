import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trading_app_021/core/theme/app_text_styles.dart';
import 'package:trading_app_021/data/repositories/portfolio_repository.dart';

import '../../../core/theme/app_colors.dart';
import '../../../features/orders/views/order_ticket_screen.dart';
import '../viewmodels/market_viewmodel.dart';
import '../widgets/stock_price_tile.dart';

class MarketScreen extends GetView<MarketViewModel> {
  const MarketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final portfolio = Get.find<PortfolioRepository>();

   
return Scaffold(
  body: SafeArea(
    child: CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '021 Trading',
                        style: AppTextStyles.heading,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        'Your market, your portfolio',
                        style: AppTextStyles.caption,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 135,
                  child: _WalletBalance(portfolio: portfolio),
                ),
              ],
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              onChanged: controller.searchStocks,
              decoration: const InputDecoration(
                hintText: 'Search stocks...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: Obx(() {
            final stocks = controller.stocks;
            const baseIndex = 26200.75;

            final averageChange = stocks.isEmpty
                ? 0.0
                : stocks.fold<double>(
                      0.0,
                      (sum, stock) => sum + stock.changePercent,
                    ) /
                    stocks.length;

            final indexValue =
                baseIndex * (1 + averageChange / 100);

            final changeValue = indexValue - baseIndex;
            final isPositive = changeValue >= 0;

            return Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF193A4A),
                    Color(0xFF17283A),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'NIFTY 50',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    indexValue.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${isPositive ? '+' : ''}${changeValue.toStringAsFixed(2)} '
                    '(${isPositive ? '+' : ''}${averageChange.toStringAsFixed(2)}%)',
                    style: TextStyle(
                      color: isPositive
                          ? AppColors.profit
                          : AppColors.loss,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Simulated live index',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Market Watch',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Obx(
                  () => DropdownButton<int>(
                    value: controller.tickRate.value,
                    underline: const SizedBox(),
                    dropdownColor: AppColors.card,
                    items: const [
                      DropdownMenuItem(value: 1, child: Text('1 tick/sec')),
                      DropdownMenuItem(value: 5, child: Text('5 ticks/sec')),
                      DropdownMenuItem(value: 10, child: Text('10 ticks/sec')),
                      DropdownMenuItem(value: 50, child: Text('50 ticks/sec')),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        controller.setTickRate(value);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),

        Obx(() {
          if (controller.isLoading.value) {
            return const SliverFillRemaining(
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final stockList = controller.filteredStocks;

          if (stockList.isEmpty) {
            return SliverFillRemaining(
              child: Center(
                child: Text(
                  'No stocks found',
                  style: AppTextStyles.body,
                ),
              ),
            );
          }

          return SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 15,
            ),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final stock = stockList[index];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: StockPriceTile(
                      key: ValueKey(stock.symbol),
                      stock: stock,
                      onTap: () {
                        Get.to(
                          () => const OrderTicketScreen(),
                          arguments: stock,
                        );
                      },
                    ),
                  );
                },
                childCount: stockList.length,
              ),
            ),
          );
        }),
      ],
    ),
  ),
);

  }
}


class _WalletBalance extends StatelessWidget {
  const _WalletBalance({
    required this.portfolio,
  });

  final PortfolioRepository portfolio;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.account_balance_wallet_outlined,
                color: AppColors.white,
                size: 15,
              ),
              SizedBox(width: 5),
              Text(
                'WALLET',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),

          Obx(() {
            final balance = portfolio.walletBalance.value;

            return Text(
              '₹${(balance / 100).toStringAsFixed(2)}',
              style: const TextStyle(
                color: AppColors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            );
          }),
        ],
      ),
    );
  }
}
