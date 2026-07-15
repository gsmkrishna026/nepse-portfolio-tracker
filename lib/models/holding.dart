class Holding {
  final String symbol;
  final String companyName;
  final int quantity;
  final double buyPrice;
  final DateTime? buyDate;

  const Holding({
    required this.symbol,
    required this.companyName,
    required this.quantity,
    required this.buyPrice,
    this.buyDate,
  });

  double get investment => quantity * buyPrice;

  Holding copyWith({
    String? symbol,
    String? companyName,
    int? quantity,
    double? buyPrice,
    DateTime? buyDate,
  }) {
    return Holding(
      symbol: symbol ?? this.symbol,
      companyName: companyName ?? this.companyName,
      quantity: quantity ?? this.quantity,
      buyPrice: buyPrice ?? this.buyPrice,
      buyDate: buyDate ?? this.buyDate,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'symbol': symbol,
      'companyName': companyName,
      'quantity': quantity,
      'buyPrice': buyPrice,
      'buyDate': buyDate?.toIso8601String(),
    };
  }

  factory Holding.fromJson(Map<String, dynamic> json) {
    return Holding(
      symbol: json['symbol'] as String,
      companyName: json['companyName'] as String,
      quantity: json['quantity'] as int,
      buyPrice: (json['buyPrice'] as num).toDouble(),
      buyDate: json['buyDate'] != null
          ? DateTime.parse(json['buyDate'] as String)
          : null,
    );
  }
}