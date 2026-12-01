
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trading_app_021/core/theme/app_text_styles.dart';
import 'package:trading_app_021/features/orders/views/order_ticket_screen.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/watchlist_model.dart';
import '../../market/viewmodels/market_viewmodel.dart';
import '../../market/widgets/stock_price_tile.dart';
import '../viewmodels/watchlist_viewmodel.dart';
import '../widgets/watchlist_card.dart';
import '../widgets/stock_picker_sheet.dart';

class WatchlistScreen extends GetView<WatchlistViewModel> {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(
          'My Watchlists',
          style: AppTextStyles.heading,
        ),
        actions: [
          IconButton(
            onPressed: _showCreateDialog,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.watchlists.isEmpty) {
          return const Center(
            child: Text('No watchlists available'),
          );
        }

        final selected = controller.selectedWatchlist;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 55,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: controller.watchlists.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  final watchlist = controller.watchlists[index];

                  return WatchlistCard(
                    name: watchlist.name,
                    isSelected:
                        controller.selectedIndex.value == index,
                    onTap: () => controller.selectWatchlist(index),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 22, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      selected.name,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'rename') {
                        _showRenameDialog(selected);
                      } else if (value == 'delete') {
                        controller.deleteWatchlist();
                      }
                    },
                    itemBuilder: (_) => const [
                      PopupMenuItem(
                        value: 'rename',
                        child: Text('Rename'),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: Text('Delete'),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _showStockPicker,
                  icon: const Icon(Icons.add),
                  label: const Text('Add Stock'),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: _buildStockList(selected),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildStockList(WatchlistModel watchlist) {
    final marketController = Get.find<MarketViewModel>();

    if (watchlist.symbols.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.bookmark_border,
              size: 55,
              color: AppColors.secondaryText,
            ),
            SizedBox(height: 12),
            Text('No stocks in this watchlist'),
            SizedBox(height: 5),
            Text(
              'Tap Add Stock to get started',
              style: TextStyle(
                color: AppColors.secondaryText,
              ),
            ),
          ],
        ),
      );
    }

    return Obx(() {
      // Observe the market stock list for live price changes.
      final marketStocks = marketController.stocks.toList();
      final symbols = controller.selectedWatchlist.symbols.toList();

      return ReorderableListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: symbols.length,
        onReorder: controller.reorderStocks,
        itemBuilder: (context, index) {
          final symbol = symbols[index];

          final matchingStocks = marketStocks.where(
            (stock) => stock.symbol == symbol,
          );

          if (matchingStocks.isEmpty) {
            return SizedBox(
              key: ValueKey('missing-$symbol'),
            );
          }

          final stock = matchingStocks.first;

          return Padding(
            key: ValueKey(symbol),
            padding: const EdgeInsets.only(bottom: 10),
            child: Dismissible(
              key: ValueKey('dismiss-$symbol'),
              direction: DismissDirection.endToStart,
              background: Container(
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                decoration: BoxDecoration(
                  color: AppColors.loss,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.delete_outline,
                  color: Colors.white,
                ),
              ),
              onDismissed: (_) {
                controller.removeStock(symbol);
              },
              child: StockPriceTile(
                stock: stock,
                onTap: () {
                  Get.to(
                    () => const OrderTicketScreen(),
                    arguments: stock,
                  );
                },
              ),
            ),
          );
        },
      );
    });
  }

  void _showStockPicker() {
    Get.bottomSheet(
      StockPickerSheet(
        selectedSymbols: controller.selectedWatchlist.symbols,
        onStockSelected: (symbol) {
          controller.addStock(symbol);
          Get.back();
        },
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  void _showCreateDialog() {
    final textController = TextEditingController();

    Get.dialog(
      AlertDialog(
        title: const Text('Create Watchlist'),
        content: TextField(
          controller: textController,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Enter watchlist name',
          ),
        ),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              controller.createWatchlist(textController.text);
              Get.back();
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  void _showRenameDialog(WatchlistModel watchlist) {
    final textController = TextEditingController(
      text: watchlist.name,
    );

    Get.dialog(
      AlertDialog(
        title: const Text('Rename Watchlist'),
        content: TextField(
          controller: textController,
          decoration: const InputDecoration(
            hintText: 'Enter new name',
          ),
        ),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              controller.renameWatchlist(textController.text);
              Get.back();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
