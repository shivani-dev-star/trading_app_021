
import 'dart:async';

import 'package:get/get.dart';

import '../../../core/services/market_feed_service.dart';
import '../../../data/models/stock_model.dart';

class MarketViewModel extends GetxController {
  final MarketFeedService _marketFeedService =
      MockMarketFeedService();

  final stocks = <StockModel>[].obs;
  final searchQuery = ''.obs;
  final isLoading = true.obs;

  StreamSubscription<List<StockModel>>? _marketSubscription;

  // Default: 1 update per second.
  final tickRate = 1.obs;

  @override
  void onInit() {
    super.onInit();
    initializeMarket();
  }

  Future<void> initializeMarket() async {
    try {
      isLoading.value = true;

      final initialStocks =
          await _marketFeedService.fetchStocks();

      stocks.assignAll(initialStocks);

      startMarketFeed();
    } catch (e) {
      Get.snackbar(
        'Market Error',
        'Unable to load market prices.',
      );
    } finally {
      isLoading.value = false;
    }
  }

  void startMarketFeed() {
    _marketSubscription?.cancel();

 final milliseconds =
    (1000 / tickRate.value).round().clamp(1, 1000).toInt();

    _marketSubscription =
        _marketFeedService
            .watchStocks(
              interval: Duration(milliseconds: milliseconds),
            )
            .listen(
              (updatedStocks) {
                stocks.assignAll(updatedStocks);
              },
              onError: (error) {
                Get.snackbar(
                  'Feed Error',
                  'Market price update failed.',
                );
              },
            );
  }

void setTickRate(int value) {
  tickRate.value = value.clamp(1, 50).toInt();
  startMarketFeed();
}

  List<StockModel> get filteredStocks {
    if (searchQuery.value.isEmpty) {
      return stocks.toList();
    }

    final query = searchQuery.value.toLowerCase();

    return stocks.where((stock) {
      return stock.symbol.toLowerCase().contains(query) ||
          stock.companyName.toLowerCase().contains(query);
    }).toList();
  }

  void searchStocks(String value) {
    searchQuery.value = value;
  }

  StockModel? getStockBySymbol(String symbol) {
    return stocks.firstWhereOrNull(
      (stock) => stock.symbol == symbol,
    );
  }

@override
void onClose() {
  _marketSubscription?.cancel();
  super.onClose();
}}