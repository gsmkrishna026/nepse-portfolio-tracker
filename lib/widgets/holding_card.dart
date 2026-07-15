import 'package:flutter/material.dart';

import '../models/holding.dart';

class HoldingCard extends StatelessWidget {
  final Holding holding;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const HoldingCard({
    super.key,
    required this.holding,
    this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      elevation: 2,
      child: ListTile(
        onTap: onTap,

        leading: CircleAvatar(
          child: Text(
            holding.symbol.substring(0, 1),
          ),
        ),

        title: Text(
          holding.symbol,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),

        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(holding.companyName),

            const SizedBox(height: 4),

            Text("Quantity : ${holding.quantity}"),

            Text(
              "Buy Price : Rs. ${holding.buyPrice.toStringAsFixed(2)}",
            ),

            Text(
              "Investment : Rs. ${holding.investment.toStringAsFixed(2)}",
            ),
          ],
        ),

        trailing: onDelete == null
            ? null
            : IconButton(
          icon: const Icon(
            Icons.delete,
            color: Colors.red,
          ),
          onPressed: onDelete,
        ),
      ),
    );
  }
}