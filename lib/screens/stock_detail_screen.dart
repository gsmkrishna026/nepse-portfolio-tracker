import 'package:flutter/material.dart';

class StockDetailScreen extends StatelessWidget {
  final String symbol;

  const StockDetailScreen({
    super.key,
    required this.symbol,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(symbol),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          "Stock Details Coming Soon\n\n$symbol",
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}