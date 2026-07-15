class StockPrice {
  final String symbol;
  final String companyName;
  final double ltp;
  final DateTime lastUpdated;

  const StockPrice({
    required this.symbol,
    required this.companyName,
    required this.ltp,
    required this.lastUpdated,
  });

  factory StockPrice.fromJson(Map<String, dynamic> json) {
    return StockPrice(
      symbol: json['symbol'] as String,
      companyName: json['company_name'] as String,
      ltp: (json['ltp'] as num).toDouble(),
      lastUpdated: DateTime.parse(json['last_updated']),
    );
  }
}