import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/portfolio_provider.dart';
import '../widgets/holding_card.dart';
import 'add_holding_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final holdings = ref.watch(portfolioProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("NEPSE Portfolio Tracker"),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddHoldingScreen()),
          );

          if (result == true) {
            ref.read(portfolioProvider.notifier).loadHoldings();

            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Holding added successfully!")),
              );
            }
          }
        },
      ),

      body: holdings.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.account_balance_wallet_outlined,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    "No holdings yet",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Tap the + button to add your first stock.",
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            )
          : RefreshIndicator(
              onRefresh: () async {
                await ref.read(portfolioProvider.notifier).loadHoldings();
              },
              child: ListView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 80),
                itemCount: holdings.length,
                itemBuilder: (context, index) {
                  final holding = holdings[index];

                  return HoldingCard(
                    holding: holding,

                    onTap: () {
                      // Edit Holding
                      // Coming soon
                    },

                    onDelete: () async {
                      final delete = await showDialog<bool>(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: const Text("Delete Holding"),
                            content: Text(
                              "Delete ${holding.symbol} from your portfolio?",
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context, false);
                                },
                                child: const Text("Cancel"),
                              ),
                              FilledButton(
                                onPressed: () {
                                  Navigator.pop(context, true);
                                },
                                child: const Text("Delete"),
                              ),
                            ],
                          );
                        },
                      );

                      if (delete == true) {
                        await ref
                            .read(portfolioProvider.notifier)
                            .removeHolding(index);

                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("${holding.symbol} deleted."),
                            ),
                          );
                        }
                      }
                    },
                  );
                },
              ),
            ),
    );
  }
}
