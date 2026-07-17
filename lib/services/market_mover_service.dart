import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/api_constants.dart';
import '../models/market_mover.dart';

class MarketMoverService {
  Future<List<MarketMover>> fetchTopGainers() async {
    return _fetch("/top-gainers");
  }

  Future<List<MarketMover>> fetchTopLosers() async {
    return _fetch("/top-losers");
  }

  Future<List<MarketMover>> fetchMostTraded() async {
    return _fetch("/most-traded");
  }

  Future<List<MarketMover>> _fetch(String endpoint) async {
    final response = await http.get(
      Uri.parse("${ApiConstants.baseUrl}$endpoint"),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to load $endpoint");
    }

    final List<dynamic> data = jsonDecode(response.body);

    return data
        .map((item) => MarketMover.fromJson(item))
        .toList();
  }
}