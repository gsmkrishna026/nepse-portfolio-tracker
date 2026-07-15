import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/holding.dart';

class StorageService {
  static const _holdingsKey = 'portfolio_holdings';

  Future<List<Holding>> loadHoldings() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString(_holdingsKey);

    if (data == null || data.isEmpty) {
      return [];
    }

    final List<dynamic> decoded = jsonDecode(data);

    return decoded
        .map((e) => Holding.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveHoldings(List<Holding> holdings) async {
    final prefs = await SharedPreferences.getInstance();

    final json = jsonEncode(
      holdings.map((e) => e.toJson()).toList(),
    );

    await prefs.setString(_holdingsKey, json);
  }

  Future<void> clearHoldings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_holdingsKey);
  }
}