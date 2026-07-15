import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/constants.dart';
import '../models/stock_price.dart';

class ApiService {
  Future<StockPrice> fetchStockPrice(String symbol) async {
    final uri = Uri.parse(
      '${AppConstants.baseUrl}/stock?symbol=${symbol.toUpperCase()}',
    );

    final response = await http
        .get(uri)
        .timeout(AppConstants.timeout);

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to load stock (${response.statusCode})',
      );
    }

    final json = jsonDecode(response.body);

    return StockPrice.fromJson(json);
  }
}