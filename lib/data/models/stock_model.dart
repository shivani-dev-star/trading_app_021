class StockModel {
  final String symbol;
  final String companyName;
  final int pricePaise;
  final int changePaise;
  final double changePercent;

  const StockModel({
    required this.symbol,
    required this.companyName,
    required this.pricePaise,
    required this.changePaise,
    required this.changePercent,
  });
}