import 'package:flutter/material.dart';

import '../providers/live_portfolio_provider.dart';

class PortfolioInsights extends StatelessWidget {
  final List<LiveHolding> holdings;

  const PortfolioInsights({
    super.key,
    required this.holdings,
  });

  @override
  Widget build(BuildContext context) {
    if (holdings.isEmpty) {
      return const SizedBox.shrink();
    }

    final best = holdings.reduce(
          (a, b) => a.profitLoss > b.profitLoss ? a : b,
    );

    final worst = holdings.reduce(
          (a, b) => a.profitLoss < b.profitLoss ? a : b,
    );

    final biggest = holdings.reduce(
          (a, b) => a.investment > b.investment ? a : b,
    );

    final highestReturn = holdings.reduce(
          (a, b) =>
      a.returnPercentage > b.returnPercentage ? a : b,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.6,
        children: [
          _InsightCard(
            title: "Best Performer",
            value: best.holding.symbol,
            subtitle:
            "Rs. ${best.profitLoss.toStringAsFixed(2)}",
            color: Colors.green,
            icon: Icons.trending_up,
          ),
          _InsightCard(
            title: "Worst Performer",
            value: worst.holding.symbol,
            subtitle:
            "Rs. ${worst.profitLoss.toStringAsFixed(2)}",
            color: Colors.red,
            icon: Icons.trending_down,
          ),
          _InsightCard(
            title: "Largest Holding",
            value: biggest.holding.symbol,
            subtitle:
            "Rs. ${biggest.investment.toStringAsFixed(2)}",
            color: Colors.blue,
            icon: Icons.account_balance_wallet,
          ),
          _InsightCard(
            title: "Highest Return",
            value: highestReturn.holding.symbol,
            subtitle:
            "${highestReturn.returnPercentage.toStringAsFixed(2)}%",
            color: Colors.orange,
            icon: Icons.emoji_events,
          ),
        ],
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final Color color;
  final IconData icon;

  const _InsightCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          mainAxisAlignment:
          MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              icon,
              color: color,
            ),
            Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              subtitle,
              style: TextStyle(
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}