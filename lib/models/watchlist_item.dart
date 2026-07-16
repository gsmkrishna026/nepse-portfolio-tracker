class WatchlistItem {
  final String symbol;
  final String companyName;

  const WatchlistItem({
    required this.symbol,
    required this.companyName,
  });

  WatchlistItem copyWith({
    String? symbol,
    String? companyName,
  }) {
    return WatchlistItem(
      symbol: symbol ?? this.symbol,
      companyName: companyName ?? this.companyName,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'symbol': symbol,
      'companyName': companyName,
    };
  }

  factory WatchlistItem.fromJson(
      Map<String, dynamic> json,
      ) {
    return WatchlistItem(
      symbol: json['symbol'] as String,
      companyName: json['companyName'] as String,
    );
  }
}