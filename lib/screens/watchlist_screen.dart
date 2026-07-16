import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/live_watchlist_provider.dart';
import '../providers/watchlist_provider.dart';

class WatchlistScreen extends ConsumerStatefulWidget {
  const WatchlistScreen({super.key});

  @override
  ConsumerState<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends ConsumerState<WatchlistScreen> {
  String _searchText = '';

  Future<void> _refreshWatchlist() async {
    ref.invalidate(liveWatchlistProvider);

    await ref.read(liveWatchlistProvider.future);
  }

  Future<void> _deleteItem(int index, String symbol) async {
    final confirmed =
        await showDialog<bool>(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text("Remove Watchlist Item"),
              content: Text("Remove $symbol from watchlist?"),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context, false);
                  },
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, true);
                  },
                  child: const Text("Remove"),
                ),
              ],
            );
          },
        ) ??
        false;

    if (!confirmed) {
      return;
    }

    await ref.read(watchlistProvider.notifier).removeWatchlistItem(index);

    ref.invalidate(liveWatchlistProvider);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("$symbol removed")));
  }

  @override
  Widget build(BuildContext context) {
    final liveWatchlist = ref.watch(liveWatchlistProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Watchlist"), centerTitle: true),
      body: liveWatchlist.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text(error.toString())),
        data: (items) {
          final filtered = items.where((item) {
            final q = _searchText.toLowerCase();

            return item.item.symbol.toLowerCase().contains(q) ||
                item.item.companyName.toLowerCase().contains(q);
          }).toList();

          if (filtered.isEmpty) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: "Search watchlist",
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchText = value;
                      });
                    },
                  ),
                ),
                const Expanded(
                  child: Center(
                    child: Text(
                      "No watchlist items.",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            );
          }
          return RefreshIndicator(
            onRefresh: _refreshWatchlist,
            child: ListView(
              padding: const EdgeInsets.only(bottom: 80),
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.search),
                      hintText: "Search watchlist",
                      border: OutlineInputBorder(),
                    ),
                    onChanged: (value) {
                      setState(() {
                        _searchText = value;
                      });
                    },
                  ),
                ),

                ...filtered.asMap().entries.map((entry) {
                  final index = entry.key;
                  final liveItem = entry.value;

                  final stock = liveItem.stock;

                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.star)),

                      title: Text(
                        liveItem.item.symbol,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),

                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(liveItem.item.companyName),

                          const SizedBox(height: 4),

                          Text(
                            stock == null
                                ? "LTP : Loading..."
                                : "LTP : Rs. ${stock.ltp.toStringAsFixed(2)}",
                          ),
                        ],
                      ),

                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          _deleteItem(index, liveItem.item.symbol);
                        },
                      ),
                    ),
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
