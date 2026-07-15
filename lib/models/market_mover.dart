class MarketMover {
  final String symbol;
  final String companyName;
  final double ltp;
  final double changePercent;
  final int volume;

  const MarketMover({
    required this.symbol,
    required this.companyName,
    required this.ltp,
    required this.changePercent,
    required this.volume,
  });

  factory MarketMover.fromJson(Map<String, dynamic> json) {
    return MarketMover(
      symbol: json['symbol']?.toString() ?? '',

      companyName: json['company_name']?.toString() ?? '',

      ltp: _toDouble(json['ltp']),

      changePercent: _toDouble(json['change_percent']),

      volume: _toInt(json['volume']),
    );
  }

  static double _toDouble(dynamic value) {
    if (value == null) {
      return 0;
    }

    if (value is num) {
      return value.toDouble();
    }

    return double.tryParse(value.toString()) ?? 0;
  }

  static int _toInt(dynamic value) {
    if (value == null) {
      return 0;
    }

    if (value is num) {
      return value.toInt();
    }

    return int.tryParse(value.toString()) ?? 0;
  }
}
