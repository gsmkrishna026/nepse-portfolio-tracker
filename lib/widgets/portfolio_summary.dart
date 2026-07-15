import 'package:flutter/material.dart';

import '../providers/live_portfolio_provider.dart';

class PortfolioSummary extends StatelessWidget {
  final List<LiveHolding> holdings;

  const PortfolioSummary({super.key, required this.holdings});

  double get totalInvestment {
    return holdings.fold(0, (sum, item) => sum + item.investment);
  }

  double get totalValue {
    return holdings.fold(0, (sum, item) => sum + item.currentValue);
  }

  double get totalProfit {
    return totalValue - totalInvestment;
  }

  double get returnPercentage {
    if (totalInvestment == 0) {
      return 0;
    }

    return (totalProfit / totalInvestment) * 100;
  }

  LiveHolding? get bestPerformer {
    if (holdings.isEmpty) {
      return null;
    }

    return holdings.reduce(
      (a, b) => a.returnPercentage > b.returnPercentage ? a : b,
    );
  }

  LiveHolding? get worstPerformer {
    if (holdings.isEmpty) {
      return null;
    }

    return holdings.reduce(
      (a, b) => a.returnPercentage < b.returnPercentage ? a : b,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isProfit = totalProfit >= 0;

    final best = bestPerformer;
    final worst = worstPerformer;

    return Card(
      margin: const EdgeInsets.all(12),

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "Portfolio Dashboard",

              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            _summaryRow("Total Stocks", holdings.length.toString()),

            _summaryRow(
              "Investment",
              "Rs. ${totalInvestment.toStringAsFixed(2)}",
            ),

            _summaryRow(
              "Current Value",
              "Rs. ${totalValue.toStringAsFixed(2)}",
            ),

            const Divider(),

            Text(
              "Profit/Loss : Rs. ${totalProfit.toStringAsFixed(2)}",

              style: TextStyle(
                fontWeight: FontWeight.bold,

                color: isProfit ? Colors.green : Colors.red,
              ),
            ),

            Text(
              "Return : ${returnPercentage.toStringAsFixed(2)}%",

              style: TextStyle(color: isProfit ? Colors.green : Colors.red),
            ),

            const Divider(),

            if (best != null)
              Text(
                "🏆 Best : ${best.holding.symbol} "
                "(${best.returnPercentage.toStringAsFixed(2)}%)",
              ),

            if (worst != null)
              Text(
                "📉 Worst : ${worst.holding.symbol} "
                "(${worst.returnPercentage.toStringAsFixed(2)}%)",
              ),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(title),

          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
