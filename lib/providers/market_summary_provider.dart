import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/market_summary.dart';
import '../services/market_service.dart';

final marketServiceProvider = Provider<MarketService>((ref) {
  return MarketService();
});

final marketSummaryProvider = FutureProvider<MarketSummary>((ref) async {
  final service = ref.read(marketServiceProvider);

  return service.fetchMarketSummary();
});
