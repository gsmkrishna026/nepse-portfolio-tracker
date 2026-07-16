import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/holding.dart';
import '../services/storage_service.dart';

final storageServiceProvider = Provider<StorageService>(
      (ref) => StorageService(),
);

final portfolioProvider =
StateNotifierProvider<PortfolioNotifier, List<Holding>>(
      (ref) {
    final storage = ref.read(storageServiceProvider);
    return PortfolioNotifier(storage);
  },
);

class PortfolioNotifier extends StateNotifier<List<Holding>> {
  final StorageService storage;

  PortfolioNotifier(this.storage) : super([]) {
    loadHoldings();
  }

  Future<void> loadHoldings() async {
    state = await storage.loadHoldings();
  }

  /// Add a holding.
  /// If the symbol already exists, merge it using weighted average cost.
  Future<void> addHolding(Holding holding) async {
    final index = state.indexWhere(
          (h) => h.symbol.toUpperCase() == holding.symbol.toUpperCase(),
    );

    if (index != -1) {
      final existing = state[index];

      final totalQuantity = existing.quantity + holding.quantity;

      final averageBuyPrice =
          ((existing.quantity * existing.buyPrice) +
              (holding.quantity * holding.buyPrice)) /
              totalQuantity;

      final updatedHolding = existing.copyWith(
        quantity: totalQuantity,
        buyPrice: averageBuyPrice,
      );

      final updated = [...state];
      updated[index] = updatedHolding;

      state = updated;
    } else {
      state = [...state, holding];
    }

    await storage.saveHoldings(state);
  }

  /// Edit an existing holding.
  Future<void> updateHolding(
      int index,
      Holding holding,
      ) async {
    final updated = [...state];

    updated[index] = holding;

    state = updated;

    await storage.saveHoldings(state);
  }

  /// Delete a holding.
  Future<void> removeHolding(int index) async {
    final updated = [...state];

    updated.removeAt(index);

    state = updated;

    await storage.saveHoldings(state);
  }

  /// Clear all holdings.
  Future<void> clearPortfolio() async {
    state = [];

    await storage.clearHoldings();
  }
}