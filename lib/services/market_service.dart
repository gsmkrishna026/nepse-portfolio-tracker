import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/market_summary.dart';


class MarketService {

  static const String _url =
      "https://newweb.nepalstock.com.np/api/nots/market-summary/";


  Future<MarketSummary> fetchMarketSummary() async {

    final response =
    await http.get(
      Uri.parse(_url),
    );


    if (response.statusCode != 200) {

      throw Exception(
        "Failed to load market summary",
      );

    }


    final data =
    jsonDecode(
      response.body,
    );


    return MarketSummary.fromJson(
      data,
    );
  }
}