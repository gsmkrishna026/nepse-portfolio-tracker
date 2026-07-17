import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/api_constants.dart';
import '../models/market_summary.dart';

class MarketService {
  Future<MarketSummary> fetchMarketSummary() async {
    final response = await http.get(
      Uri.parse("${ApiConstants.baseUrl}/market-summary"),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to load market summary");
    }

    final data = jsonDecode(response.body);

    return MarketSummary.fromJson(data);
  }
}