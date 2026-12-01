
import 'dart:convert';

import 'package:get/get.dart';

import '../../core/services/storage_service.dart';
import '../models/stock_model.dart';
import '../models/holding_model.dart';
import '../models/order_model.dart';

class PortfolioRepository {
  static const String walletKey = 'wallet_balance';
  static const String holdingsKey = 'portfolio_holdings';
  static const String ordersKey = 'portfolio_orders';

  // Initial wallet balance = ₹1,00,000
  int walletBalancePaise = 10000000;

  // Reactive wallet balance for UI updates
  final RxInt walletBalance = 10000000.obs;

  final List<HoldingModel> holdings = [];
  final List<OrderModel> orders = [];

  // Load saved portfolio data
  Future<void> loadData() async {
    walletBalancePaise = StorageService.getInt(
      walletKey,
      defaultValue: 10000000,
    );

    // Sync reactive wallet balance
    walletBalance.value = walletBalancePaise;

    final holdingsJson = StorageService.getString(holdingsKey);
    final ordersJson = StorageService.getString(ordersKey);

    if (holdingsJson != null) {
      final List<dynamic> decoded = jsonDecode(holdingsJson);

      holdings
        ..clear()
        ..addAll(
          decoded.map(
            (item) => HoldingModel.fromJson(item),
          ),
        );
    }

    if (ordersJson != null) {
      final List<dynamic> decoded = jsonDecode(ordersJson);

      orders
        ..clear()
        ..addAll(
          decoded.map(
            (item) => OrderModel.fromJson(item),
          ),
        );
    }
  }

  // Save portfolio data
  Future<void> _saveData() async {
    await StorageService.setInt(
      walletKey,
      walletBalancePaise,
    );

    await StorageService.setString(
      holdingsKey,
      jsonEncode(
        holdings.map((item) => item.toJson()).toList(),
      ),
    );

    await StorageService.setString(
      ordersKey,
      jsonEncode(
        orders.map((item) => item.toJson()).toList(),
      ),
    );
  }

  // Execute Buy / Sell order
  Future<String?> executeOrder({
    required StockModel stock,
    required bool isBuy,
    required int quantity,
    required int executionPricePaise,
  }) async {
    if (quantity <= 0 || executionPricePaise <= 0) {
      return 'Please enter a valid quantity and price.';
    }

    final totalValue = executionPricePaise * quantity;

    final holdingIndex = holdings.indexWhere(
      (item) => item.symbol == stock.symbol,
    );

    if (isBuy) {
      // Check wallet balance
      if (walletBalancePaise < totalValue) {
        return 'Insufficient wallet balance.';
      }

      walletBalancePaise -= totalValue;

      if (holdingIndex == -1) {
        // First purchase
        holdings.add(
          HoldingModel(
            symbol: stock.symbol,
            companyName: stock.companyName,
            quantity: quantity,
            averageCostPaise: executionPricePaise,
          ),
        );
      } else {
        // Update existing holding
        final holding = holdings[holdingIndex];

        final oldInvestment =
            holding.averageCostPaise * holding.quantity;

        final newInvestment = executionPricePaise * quantity;

        final newQuantity = holding.quantity + quantity;

        holding.averageCostPaise =
            (oldInvestment + newInvestment) ~/ newQuantity;

        holding.quantity = newQuantity;
      }
    } else {
      // Check available shares
      if (holdingIndex == -1 ||
          holdings[holdingIndex].quantity < quantity) {
        return 'Insufficient shares to sell.';
      }

      walletBalancePaise += totalValue;

      holdings[holdingIndex].quantity -= quantity;

      if (holdings[holdingIndex].quantity == 0) {
        holdings.removeAt(holdingIndex);
      }
    }

    // Add order to history
    orders.insert(
      0,
      OrderModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        symbol: stock.symbol,
        companyName: stock.companyName,
        side: isBuy ? 'BUY' : 'SELL',
        quantity: quantity,
        executionPricePaise: executionPricePaise,
        totalValuePaise: totalValue,
        createdAt: DateTime.now(),
      ),
    );

    // Update UI immediately
    walletBalance.value = walletBalancePaise;

    // Save data locally
    await _saveData();

    return null;
  }

  // Reset portfolio for testing
  Future<void> resetPortfolio() async {
    walletBalancePaise = 10000000;
    walletBalance.value = walletBalancePaise;

    holdings.clear();
    orders.clear();

    await _saveData();
  }
}
