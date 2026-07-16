import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../providers/live_portfolio_provider.dart';

class PortfolioPieChart extends StatelessWidget {
  final List<LiveHolding> holdings;

  const PortfolioPieChart({
    super.key,
    required this.holdings,
  });

  @override
  Widget build(BuildContext context) {
    if (holdings.isEmpty) {
      return const SizedBox.shrink();
    }

    final totalInvestment = holdings.fold<double>(
      0,
          (sum, item) => sum + item.investment,
    );

    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Portfolio Allocation",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 250,
              child: PieChart(
                PieChartData(
                  centerSpaceRadius: 45,
                  sectionsSpace: 2,
                  sections: List.generate(
                    holdings.length,
                        (index) {
                      final holding = holdings[index];

                      final percent =
                          holding.investment / totalInvestment;

                      return PieChartSectionData(
                        value: holding.investment,
                        radius: 70,
                        title:
                        "${(percent * 100).toStringAsFixed(1)}%",
                        titleStyle: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            ...holdings.map(
                  (holding) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 5,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        holding.holding.symbol,
                      ),
                    ),
                    Text(
                      "Rs. ${holding.investment.toStringAsFixed(0)}",
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}