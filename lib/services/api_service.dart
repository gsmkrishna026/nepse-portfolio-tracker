import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/stock_price.dart';

class ApiService {
  static const String baseUrl =
      "https://nepsetty.kokomo.workers.dev/api/stock?symbol=";

  Future<StockPrice> fetchStockPrice(String symbol) async {
    final url = Uri.parse(
      "$baseUrl${symbol.toUpperCase()}",
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception(
        "Failed to load stock data",
      );
    }

    final Map<String, dynamic> data =
    jsonDecode(response.body);

    return StockPrice.fromJson(data);
  }
}