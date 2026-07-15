import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/live_portfolio_provider.dart';
import '../providers/portfolio_provider.dart';
import '../widgets/holding_card.dart';
import '../widgets/portfolio_summary.dart';
import '../widgets/performance_chart.dart';
import 'add_holding_screen.dart';
import 'edit_holding_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<void> _deleteHolding(
    BuildContext context,
    WidgetRef ref,
    int index,
    String symbol,
  ) async {
    final confirm = await showDialog<bool>(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text("Delete Holding"),

          content: Text("Remove $symbol from portfolio?"),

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

    if (confirm == true) {
      await ref.read(portfolioProvider.notifier).removeHolding(index);

      ref.invalidate(livePortfolioProvider);

      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("$symbol deleted")));
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final livePortfolio = ref.watch(livePortfolioProvider);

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
            ref.invalidate(livePortfolioProvider);
          }
        },
      ),

      body: livePortfolio.when(
        loading: () => const Center(child: CircularProgressIndicator()),

        error: (error, stack) => Center(child: Text(error.toString())),

        data: (holdings) {
          if (holdings.isEmpty) {
            return const Center(
              child: Text(
                "No holdings yet.\nTap + to add your first stock.",

                textAlign: TextAlign.center,

                style: TextStyle(fontSize: 18),
              ),
            );
          }

          final investment = holdings.fold<double>(
            0,

            (sum, item) => sum + item.investment,
          );

          final currentValue = holdings.fold<double>(
            0,

            (sum, item) => sum + item.currentValue,
          );

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(livePortfolioProvider);
            },

            child: ListView(
              padding: const EdgeInsets.only(bottom: 80),

              children: [
                PortfolioSummary(holdings: holdings),

                PerformanceChart(
                  investment: investment,

                  currentValue: currentValue,
                ),

                ...holdings.asMap().entries.map((entry) {
                  final index = entry.key;

                  final liveHolding = entry.value;

                  return HoldingCard(
                    liveHolding: liveHolding,

                    onEdit: () async {
                      final result = await Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (_) => EditHoldingScreen(
                            holding: liveHolding.holding,

                            index: index,
                          ),
                        ),
                      );

                      if (result == true) {
                        ref.invalidate(livePortfolioProvider);
                      }
                    },

                    onDelete: () {
                      _deleteHolding(
                        context,

                        ref,

                        index,

                        liveHolding.holding.symbol,
                      );
                    },
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}
