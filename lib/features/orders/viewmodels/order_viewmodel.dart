
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../data/models/stock_model.dart';
import '../../../data/repositories/portfolio_repository.dart';
import '../../../core/theme/app_colors.dart';
import '../views/order_confirmation_screen.dart';
import '../../holdings/viewmodels/holdings_viewmodel.dart';
import 'order_history_viewmodel.dart';

class OrderViewModel extends GetxController {
  final isBuy = true.obs;
  final quantity = 1.obs;
  final isProcessing = false.obs;

  void selectBuy() {
    isBuy.value = true;
  }

  void selectSell() {
    isBuy.value = false;
  }

  void increaseQuantity() {
    quantity.value++;
  }

  void decreaseQuantity() {
    if (quantity.value > 1) {
      quantity.value--;
    }
  }

  void updateQuantity(String value) {
    final parsed = int.tryParse(value);

    if (parsed != null && parsed > 0) {
      quantity.value = parsed;
    }
  }

  void reset() {
    isBuy.value = true;
    quantity.value = 1;
  }

  Future<void> placeOrder(StockModel stock) async {
    if (isProcessing.value) return;

    isProcessing.value = true;

    try {
      final repository = Get.find<PortfolioRepository>();

      final executionPrice = stock.pricePaise;

      final error = await repository.executeOrder(
        stock: stock,
        isBuy: isBuy.value,
        quantity: quantity.value,
        executionPricePaise: executionPrice,
      );

      if (error != null) {
        Get.snackbar(
          'Order Failed',
          error,
          backgroundColor: AppColors.card,
          colorText: AppColors.white,
        );
        return;
      }

      // Refresh portfolio screens if already initialized.
      if (Get.isRegistered<HoldingsViewModel>()) {
        Get.find<HoldingsViewModel>().loadHoldings();
      }

      if (Get.isRegistered<OrderHistoryViewModel>()) {
        Get.find<OrderHistoryViewModel>().loadOrders();
      }

      Get.to(
        () => const OrderConfirmationScreen(),
        arguments: {
          'stock': stock,
          'isBuy': isBuy.value,
          'quantity': quantity.value,
          'executionPricePaise': executionPrice,
        },
      );
    } catch (e, stackTrace) {
      debugPrint('ORDER ERROR: $e');
      debugPrint('ORDER STACK TRACE: $stackTrace');

      Get.snackbar(
        'Order Error',
        e.toString(),
        backgroundColor: AppColors.card,
        colorText: AppColors.white,
        duration: const Duration(seconds: 8),
      );
    } finally {
      isProcessing.value = false;
    }
  }
}
