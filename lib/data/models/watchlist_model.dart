class WatchlistModel {
  final String id;
  String name;
  List<String> symbols;

  WatchlistModel({
    required this.id,
    required this.name,
    required this.symbols,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'symbols': symbols,
  };

  factory WatchlistModel.fromJson(Map<String, dynamic> json) {
    return WatchlistModel(
      id: json['id'],
      name: json['name'],
      symbols: List<String>.from(json['symbols']),
    );
  }
}