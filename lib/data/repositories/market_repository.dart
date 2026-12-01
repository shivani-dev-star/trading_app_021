import '../../core/services/market_feed_service.dart';
import '../models/stock_model.dart';

class MarketRepository {
  const MarketRepository(this._feedService);

  final MarketFeedService _feedService;

  Future<List<StockModel>> fetchStocks() => _feedService.fetchStocks();
}
