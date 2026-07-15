import 'package:flutter/material.dart';

import '../providers/live_portfolio_provider.dart';

class PortfolioSummary extends StatelessWidget {
  final List<LiveHolding> holdings;

  const PortfolioSummary({
    super.key,
    required this.holdings,
  });

  double get totalInvestment {
    return holdings.fold(
      0,
          (sum, item) => sum + item.investment,
    );
  }

  double get totalValue {
    return holdings.fold(
      0,
          (sum, item) => sum + item.currentValue,
    );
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

  @override
  Widget build(BuildContext context) {
    final isProfit = totalProfit >= 0;

    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            const Text(
              "Portfolio Summary",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              "Investment : Rs. ${totalInvestment.toStringAsFixed(2)}",
            ),

            Text(
              "Current Value : Rs. ${totalValue.toStringAsFixed(2)}",
            ),

            const SizedBox(height: 8),

            Text(
              "Profit/Loss : Rs. ${totalProfit.toStringAsFixed(2)}",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isProfit
                    ? Colors.green
                    : Colors.red,
              ),
            ),

            Text(
              "Return : ${returnPercentage.toStringAsFixed(2)}%",
              style: TextStyle(
                color: isProfit
                    ? Colors.green
                    : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}