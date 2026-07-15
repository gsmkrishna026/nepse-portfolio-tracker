import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/market_mover.dart';

class MarketMoverService {
  static const String _baseUrl = "https://newweb.nepalstock.com.np/api/nots/";

  Future<List<MarketMover>> fetchTopGainers() async {
    return _fetch("top-ten/gainer");
  }

  Future<List<MarketMover>> fetchTopLosers() async {
    return _fetch("top-ten/loser");
  }

  Future<List<MarketMover>> fetchMostTraded() async {
    return _fetch("top-ten/trade-qty");
  }

  Future<List<MarketMover>> _fetch(String endpoint) async {
    final response = await http.get(Uri.parse("$_baseUrl$endpoint"));

    if (response.statusCode != 200) {
      throw Exception("Failed to load $endpoint");
    }

    final decoded = jsonDecode(response.body);

    final List data = decoded is List ? decoded : decoded['data'] ?? [];

    return data.map((item) => MarketMover.fromJson(item)).toList();
  }
}
