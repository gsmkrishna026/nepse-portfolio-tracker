import 'package:flutter/material.dart';

import '../providers/live_portfolio_provider.dart';

class HoldingCard extends StatelessWidget {
  final LiveHolding liveHolding;
  final VoidCallback? onDelete;

  const HoldingCard({
    super.key,
    required this.liveHolding,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final holding = liveHolding.holding;

    final profit = liveHolding.profitLoss;
    final isProfit = profit >= 0;

    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  holding.symbol,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  onPressed: onDelete,
                ),
              ],
            ),

            Text(
              holding.companyName,
            ),

            const Divider(),

            Text(
              "Quantity : ${holding.quantity}",
            ),

            Text(
              "Buy Price : Rs. ${holding.buyPrice.toStringAsFixed(2)}",
            ),

            Text(
              "LTP : Rs. ${
                  liveHolding.stock?.ltp.toStringAsFixed(2)
                      ?? "Loading"
              }",
            ),

            const SizedBox(height: 8),

            Text(
              "Investment : Rs. ${
                  liveHolding.investment.toStringAsFixed(2)
              }",
            ),

            Text(
              "Current Value : Rs. ${
                  liveHolding.currentValue.toStringAsFixed(2)
              }",
            ),

            const SizedBox(height: 8),

            Text(
              "Profit/Loss : Rs. ${
                  profit.toStringAsFixed(2)
              }",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isProfit
                    ? Colors.green
                    : Colors.red,
              ),
            ),

            Text(
              "Return : ${
                  liveHolding.returnPercentage
                      .toStringAsFixed(2)
              }%",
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