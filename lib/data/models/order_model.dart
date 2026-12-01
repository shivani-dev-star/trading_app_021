
class OrderModel {
  final String id;
  final String symbol;
  final String companyName;
  final String side;
  final int quantity;
  final int executionPricePaise;
  final int totalValuePaise;
  final DateTime createdAt;

  OrderModel({
    required this.id,
    required this.symbol,
    required this.companyName,
    required this.side,
    required this.quantity,
    required this.executionPricePaise,
    required this.totalValuePaise,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'symbol': symbol,
        'companyName': companyName,
        'side': side,
        'quantity': quantity,
        'executionPricePaise': executionPricePaise,
        'totalValuePaise': totalValuePaise,
        'createdAt': createdAt.toIso8601String(),
      };

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      symbol: json['symbol'],
      companyName: json['companyName'],
      side: json['side'],
      quantity: json['quantity'],
      executionPricePaise: json['executionPricePaise'],
      totalValuePaise: json['totalValuePaise'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
