import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/market_summary_provider.dart';
import '../providers/market_mover_provider.dart';
import '../models/market_mover.dart';
import '../models/watchlist_item.dart';
import '../providers/watchlist_provider.dart';
import 'stock_detail_screen.dart';

class MarketScreen extends ConsumerStatefulWidget {
  const MarketScreen({super.key});

  @override
  ConsumerState<MarketScreen> createState() =>
      _MarketScreenState();
}

class _MarketScreenState
    extends ConsumerState<MarketScreen> {

  @override
  Widget build(BuildContext context) {
    final market = ref.watch(marketSummaryProvider);

    final gainers = ref.watch(topGainersProvider);

    final losers = ref.watch(topLosersProvider);

    final traded = ref.watch(mostTradedProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("NEPSE Market"), centerTitle: true),

      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(marketSummaryProvider);

          ref.invalidate(topGainersProvider);

          ref.invalidate(topLosersProvider);

          ref.invalidate(mostTradedProvider);
        },

        child: ListView(
          padding: const EdgeInsets.all(12),

          children: [
            market.when(
              loading: () => const Center(child: CircularProgressIndicator()),

              error: (error, stack) => Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),

                  child: Text(error.toString()),
                ),
              ),

              data: (summary) {
                final positive = summary.change >= 0;

                return Card(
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

                        const Divider(),

                        Text(
                          "Turnover: Rs. "
                          "${summary.turnover.toStringAsFixed(2)}",
                        ),

                        Text(
                          "Volume: "
                          "${summary.volume}",
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

            _sectionTitle("🔥 Most Traded"),

            _moverList(traded),

            _sectionTitle("📈 Top Gainers"),

            _moverList(gainers),

            _sectionTitle("📉 Top Losers"),

            _moverList(losers),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.all(12),

      child: Text(
        title,

        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _moverList(AsyncValue<List<MarketMover>> data) {
    return data.when(
      loading: () => const Center(child: CircularProgressIndicator()),

      error: (error, stack) => Card(
        child: Padding(
          padding: const EdgeInsets.all(12),

          child: Text(error.toString()),
        ),
      ),

      data: (items) {
        if (items.isEmpty) {
          return const Card(
            child: Padding(
              padding: EdgeInsets.all(12),

              child: Text("No data available"),
            ),
          );
        }

        return Column(
          children: items.take(5).map((stock) {
            final positive = stock.changePercent >= 0;

            return Card(
              child: ListTile(onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StockDetailScreen(
                      symbol: stock.symbol,
                    ),
                  ),
                );
              },
                title: Text(stock.symbol),

                subtitle: Text(stock.companyName),

                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(stock.ltp.toStringAsFixed(2)),
                        Text(
                          "${stock.changePercent >= 0 ? '+' : ''}${stock.changePercent.toStringAsFixed(2)}%",
                          style: TextStyle(
                            color: positive ? Colors.green : Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(width: 8),

                    IconButton(
                      tooltip: "Add to Watchlist",
                      icon: const Icon(
                        Icons.star_border,
                        color: Colors.amber,
                      ),
                      onPressed: () async {
                        final notifier =
                        ref.read(watchlistProvider.notifier);

                        final exists = ref
                            .read(watchlistProvider)
                            .any((e) => e.symbol == stock.symbol);

                        if (exists) {
                          if (!mounted) return;

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                "${stock.symbol} is already in Watchlist",
                              ),
                            ),
                          );
                          return;
                        }

                        await notifier.addWatchlistItem(
                          WatchlistItem(
                            symbol: stock.symbol,
                            companyName: stock.companyName,
                          ),
                        );

                        if (!mounted) return;

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "${stock.symbol} added to Watchlist",
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
