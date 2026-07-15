import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/stock_price.dart';
import '../services/api_service.dart';

final marketProvider =
StateNotifierProvider<MarketNotifier, AsyncValue<StockPrice?>>(
      (ref) => MarketNotifier(),
);

class MarketNotifier extends StateNotifier<AsyncValue<StockPrice?>> {
  MarketNotifier() : super(const AsyncData(null));

  final ApiService _apiService = ApiService();

  Future<void> fetchStock(String symbol) async {
    state = const AsyncLoading();

    try {
      final stock = await _apiService.fetchStockPrice(
        symbol.trim().toUpperCase(),
      );

      state = AsyncData(stock);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }

  void clear() {
    state = const AsyncData(null);
  }
}