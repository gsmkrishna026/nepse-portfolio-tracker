import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/stock_price.dart';
import '../models/watchlist_item.dart';
import '../services/api_service.dart';
import 'watchlist_provider.dart';


class LiveWatchlistItem {
  final WatchlistItem item;
  final StockPrice? stock;


  const LiveWatchlistItem({
    required this.item,
    this.stock,
  });
}

final apiServiceProvider = Provider<ApiService>(
      (ref) => ApiService(),
);

final liveWatchlistProvider =
FutureProvider<List<LiveWatchlistItem>>(
      (ref) async {
    final watchlist = ref.watch(watchlistProvider);

    final api = ref.read(apiServiceProvider);

    final List<LiveWatchlistItem> result = [];

    for (final item in watchlist) {
      try {
        final stock = await api.fetchStockPrice(
          item.symbol,
        );

        result.add(
          LiveWatchlistItem(
            item: item,
            stock: stock,
          ),
        );
      } catch (_) {
        result.add(
          LiveWatchlistItem(
            item: item,
          ),
        );
      }
    }

    return result;
  },
);