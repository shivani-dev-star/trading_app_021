import 'package:get/get.dart';

import '../features/market/viewmodels/market_viewmodel.dart';
import '../features/watchlist/viewmodels/watchlist_viewmodel.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(MarketViewModel(), permanent: true);
    Get.put(WatchlistViewModel(), permanent: true);
  }
}