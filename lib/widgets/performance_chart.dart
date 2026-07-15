import 'package:flutter/material.dart';

class PerformanceChart extends StatelessWidget {
  final double investment;
  final double currentValue;

  const PerformanceChart({
    super.key,
    required this.investment,
    required this.currentValue,
  });

  @override
  Widget build(BuildContext context) {
    final profit = currentValue - investment;

    final isProfit = profit >= 0;

    return Card(
      margin: const EdgeInsets.all(12),

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "Performance",

              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            Text("Investment"),

            LinearProgressIndicator(value: 1),

            const SizedBox(height: 12),

            Text("Current Value"),

            LinearProgressIndicator(
              value: investment == 0
                  ? 0
                  : (currentValue / investment).clamp(0.0, 1.0),
            ),

            const SizedBox(height: 16),

            Text(
              "Profit/Loss: Rs. "
              "${profit.toStringAsFixed(2)}",

              style: TextStyle(
                fontWeight: FontWeight.bold,

                color: isProfit ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
