import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/holding.dart';
import '../models/watchlist_item.dart';

class StorageService {
  static const _holdingsKey = 'portfolio_holdings';
  static const _watchlistKey = 'watchlist';

  // =========================
  // Portfolio
  // =========================

  Future<List<Holding>> loadHoldings() async {
    final prefs = await SharedPreferences.getInstance();

    final jsonString = prefs.getString(_holdingsKey);

    if (jsonString == null) {
      return [];
    }

    final List<dynamic> decoded = jsonDecode(jsonString);

    return decoded
        .map((e) => Holding.fromJson(e))
        .toList();
  }

  Future<void> saveHoldings(
      List<Holding> holdings,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    final jsonString = jsonEncode(
      holdings.map((e) => e.toJson()).toList(),
    );

    await prefs.setString(
      _holdingsKey,
      jsonString,
    );
  }

  Future<void> clearHoldings() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_holdingsKey);
  }

  // =========================
  // Watchlist
  // =========================

  Future<List<WatchlistItem>> loadWatchlist() async {
    final prefs = await SharedPreferences.getInstance();

    final jsonString = prefs.getString(_watchlistKey);

    if (jsonString == null) {
      return [];
    }

    final List<dynamic> decoded = jsonDecode(jsonString);

    return decoded
        .map((e) => WatchlistItem.fromJson(e))
        .toList();
  }

  Future<void> saveWatchlist(
      List<WatchlistItem> items,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    final jsonString = jsonEncode(
      items.map((e) => e.toJson()).toList(),
    );

    await prefs.setString(
      _watchlistKey,
      jsonString,
    );
  }

  Future<void> clearWatchlist() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_watchlistKey);
  }
}