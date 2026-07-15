class MarketSummary {
  final double nepseIndex;
  final double change;
  final double changePercent;
  final double turnover;
  final int volume;

  const MarketSummary({
    required this.nepseIndex,
    required this.change,
    required this.changePercent,
    required this.turnover,
    required this.volume,
  });

  factory MarketSummary.fromJson(Map<String, dynamic> json) {
    return MarketSummary(
      nepseIndex: _toDouble(json['nepse_index']),

      change: _toDouble(json['change']),

      changePercent: _toDouble(json['change_percent']),

      turnover: _toDouble(json['turnover']),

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

    if (value is int) {
      return value;
    }

    if (value is num) {
      return value.toInt();
    }

    return int.tryParse(value.toString()) ?? 0;
  }
}
