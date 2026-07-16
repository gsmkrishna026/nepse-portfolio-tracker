import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/watchlist_item.dart';
import '../services/storage_service.dart';
import 'portfolio_provider.dart';

final watchlistProvider =
StateNotifierProvider<WatchlistNotifier, List<WatchlistItem>>(
      (ref) {
    final storage = ref.read(storageServiceProvider);
    return WatchlistNotifier(storage);
  },
);

class WatchlistNotifier extends StateNotifier<List<WatchlistItem>> {
  final StorageService storage;

  WatchlistNotifier(this.storage) : super([]) {
    loadWatchlist();
  }

  Future<void> loadWatchlist() async {
    state = await storage.loadWatchlist();
  }

  Future<void> addWatchlistItem(
      WatchlistItem item,
      ) async {
    if (state.any((e) => e.symbol == item.symbol)) {
      return;
    }

    state = [
      ...state,
      item,
    ];

    await storage.saveWatchlist(state);
  }

  Future<void> removeWatchlistItem(
      int index,
      ) async {
    final updated = [...state];

    updated.removeAt(index);

    state = updated;

    await storage.saveWatchlist(state);
  }

  Future<void> clearWatchlist() async {
    state = [];

    await storage.clearWatchlist();
  }
}