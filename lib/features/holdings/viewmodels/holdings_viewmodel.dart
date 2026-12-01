
import 'package:get/get.dart';

import '../../../data/models/holding_model.dart';
import '../../../data/repositories/portfolio_repository.dart';
import '../../../features/market/viewmodels/market_viewmodel.dart';

class HoldingsViewModel extends GetxController {
  final holdings = <HoldingModel>[].obs;

  final repository = Get.find<PortfolioRepository>();
  final marketController = Get.find<MarketViewModel>();

  final sortBy = 'value'.obs;

  @override
  void onInit() {
    super.onInit();
    loadHoldings();
  }

  void loadHoldings() {
    holdings.assignAll(repository.holdings);
  }

  int getCurrentPrice(String symbol) {
    final stock = marketController.stocks.firstWhereOrNull(
      (item) => item.symbol == symbol,
    );

    return stock?.pricePaise ?? 0;
  }

  int currentValue(HoldingModel holding) {
    return getCurrentPrice(holding.symbol) * holding.quantity;
  }

  int investedValue(HoldingModel holding) {
    return holding.averageCostPaise * holding.quantity;
  }

  int profitLoss(HoldingModel holding) {
    return currentValue(holding) - investedValue(holding);
  }

  double profitLossPercent(HoldingModel holding) {
    final invested = investedValue(holding);

    if (invested == 0) return 0;

    return (profitLoss(holding) / invested) * 100;
  }

  int get totalInvestment {
    return holdings.fold(
      0,
      (total, holding) => total + investedValue(holding),
    );
  }

  int get totalCurrentValue {
    return holdings.fold(
      0,
      (total, holding) => total + currentValue(holding),
    );
  }

  int get totalProfitLoss {
    return totalCurrentValue - totalInvestment;
  }

  void changeSort(String value) {
    sortBy.value = value;

    final sorted = [...holdings];

    if (value == 'profit') {
      sorted.sort(
        (a, b) => profitLoss(b).compareTo(profitLoss(a)),
      );
    } else if (value == 'symbol') {
      sorted.sort(
        (a, b) => a.symbol.compareTo(b.symbol),
      );
    } else {
      sorted.sort(
        (a, b) => currentValue(b).compareTo(currentValue(a)),
      );
    }

    holdings.assignAll(sorted);
  }
}
