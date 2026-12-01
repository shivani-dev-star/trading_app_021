
class HoldingModel {
  final String symbol;
  final String companyName;
  int quantity;
  int averageCostPaise;

  HoldingModel({
    required this.symbol,
    required this.companyName,
    required this.quantity,
    required this.averageCostPaise,
  });

  Map<String, dynamic> toJson() => {
        'symbol': symbol,
        'companyName': companyName,
        'quantity': quantity,
        'averageCostPaise': averageCostPaise,
      };

  factory HoldingModel.fromJson(Map<String, dynamic> json) {
    return HoldingModel(
      symbol: json['symbol'],
      companyName: json['companyName'],
      quantity: json['quantity'],
      averageCostPaise: json['averageCostPaise'],
    );
  }
}
