import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/market_mover.dart';
import '../services/market_mover_service.dart';

final marketMoverServiceProvider = Provider<MarketMoverService>((ref) {
  return MarketMoverService();
});

final topGainersProvider = FutureProvider<List<MarketMover>>((ref) async {
  final service = ref.read(marketMoverServiceProvider);

  return service.fetchTopGainers();
});

final topLosersProvider = FutureProvider<List<MarketMover>>((ref) async {
  final service = ref.read(marketMoverServiceProvider);

  return service.fetchTopLosers();
});

final mostTradedProvider = FutureProvider<List<MarketMover>>((ref) async {
  final service = ref.read(marketMoverServiceProvider);

  return service.fetchMostTraded();
});
