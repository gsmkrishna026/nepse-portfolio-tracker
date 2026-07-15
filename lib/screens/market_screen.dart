import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/market_summary_provider.dart';

class MarketScreen extends ConsumerWidget {
  const MarketScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final market = ref.watch(marketSummaryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("NEPSE Market"), centerTitle: true),

      body: market.when(
        loading: () => const Center(child: CircularProgressIndicator()),

        error: (error, stack) => Center(child: Text(error.toString())),

        data: (summary) {
          final positive = summary.change >= 0;

          return ListView(
            padding: const EdgeInsets.all(16),

            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Text(
                        "NEPSE Index",

                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        summary.nepseIndex.toStringAsFixed(2),

                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "${summary.change >= 0 ? '+' : ''}"
                        "${summary.change.toStringAsFixed(2)} "
                        "(${summary.changePercent.toStringAsFixed(2)}%)",

                        style: TextStyle(
                          color: positive ? Colors.green : Colors.red,

                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Card(
                child: ListTile(
                  title: const Text("Turnover"),

                  trailing: Text(
                    "Rs. "
                    "${summary.turnover.toStringAsFixed(2)}",

                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              Card(
                child: ListTile(
                  title: const Text("Volume"),

                  trailing: Text(
                    summary.volume.toString(),

                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
