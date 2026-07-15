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


  Future<void> addHolding(Holding holding) async {
    state = [
      ...state,
      holding,
    ];

    await storage.saveHoldings(state);
  }


  Future<void> updateHolding(
      int index,
      Holding holding,
      ) async {
    final updated = [...state];

    updated[index] = holding;

    state = updated;

    await storage.saveHoldings(state);
  }


  Future<void> removeHolding(int index) async {
    final updated = [...state];

    updated.removeAt(index);

    state = updated;

    await storage.saveHoldings(state);
  }


  Future<void> clearPortfolio() async {
    state = [];

    await storage.clearHoldings();
  }
}