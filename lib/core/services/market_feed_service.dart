
import 'dart:async';
import 'dart:math';

import '../../data/models/stock_model.dart';

abstract interface class MarketFeedService {
  Future<List<StockModel>> fetchStocks();

  Stream<List<StockModel>> watchStocks({
    required Duration interval,
  });
}

class MockMarketFeedService implements MarketFeedService {
  final Random _random = Random();

  final List<StockModel> _stocks = [
    const StockModel(
      symbol: 'RELIANCE',
      companyName: 'Reliance Industries',
      pricePaise: 125000,
      changePaise: 1250,
      changePercent: 1.00,
    ),
    const StockModel(
      symbol: 'TCS',
      companyName: 'Tata Consultancy Services',
      pricePaise: 350000,
      changePaise: -2100,
      changePercent: -0.60,
    ),
    const StockModel(
      symbol: 'INFY',
      companyName: 'Infosys Limited',
      pricePaise: 180000,
      changePaise: 1800,
      changePercent: 1.01,
    ),
    const StockModel(
      symbol: 'HDFCBANK',
      companyName: 'HDFC Bank',
      pricePaise: 170000,
      changePaise: 850,
      changePercent: 0.50,
    ),
    const StockModel(
      symbol: 'ICICIBANK',
      companyName: 'ICICI Bank',
      pricePaise: 130000,
      changePaise: -650,
      changePercent: -0.50,
    ),
    const StockModel(
      symbol: 'SBIN',
      companyName: 'State Bank of India',
      pricePaise: 85000,
      changePaise: 1200,
      changePercent: 1.43,
    ),
    const StockModel(
      symbol: 'ITC',
      companyName: 'ITC Limited',
      pricePaise: 45000,
      changePaise: -300,
      changePercent: -0.66,
    ),
    const StockModel(
      symbol: 'LT',
      companyName: 'Larsen & Toubro',
      pricePaise: 380000,
      changePaise: 2500,
      changePercent: 0.66,
    ),
    const StockModel(
      symbol: 'BHARTIARTL',
      companyName: 'Bharti Airtel',
      pricePaise: 190000,
      changePaise: 1500,
      changePercent: 0.80,
    ),
    const StockModel(
      symbol: 'AXISBANK',
      companyName: 'Axis Bank',
      pricePaise: 115000,
      changePaise: -900,
      changePercent: -0.78,
    ),
  ];

  // Day's previous closing prices remain fixed.
  late final Map<String, int> _previousClosePrices = {
    for (final stock in _stocks)
      stock.symbol: stock.pricePaise - stock.changePaise,
  };

  @override
  Future<List<StockModel>> fetchStocks() async {
    return List<StockModel>.from(_stocks);
  }

  @override
  Stream<List<StockModel>> watchStocks({
    required Duration interval,
  }) {
    return Stream.periodic(
      interval,
      (_) => _generateNextTick(),
    );
  }

  List<StockModel> _generateNextTick() {
    for (int i = 0; i < _stocks.length; i++) {
      final oldStock = _stocks[i];

      // Random price movement between -50 and +50 paise.
      final movement = _random.nextInt(101) - 50;

      final newPrice = max(
        100,
        oldStock.pricePaise + movement,
      );

      final previousClose =
          _previousClosePrices[oldStock.symbol]!;

      final change = newPrice - previousClose;

      final changePercent = previousClose == 0
          ? 0.0
          : (change / previousClose) * 100;

      _stocks[i] = StockModel(
        symbol: oldStock.symbol,
        companyName: oldStock.companyName,
        pricePaise: newPrice,
        changePaise: change,
        changePercent: changePercent,
      );
    }

    return List<StockModel>.from(_stocks);
  }
}
