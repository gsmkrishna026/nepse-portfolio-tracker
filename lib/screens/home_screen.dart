import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/live_portfolio_provider.dart';
import '../providers/portfolio_provider.dart';
import '../widgets/holding_card.dart';
import '../widgets/performance_chart.dart';
import '../widgets/portfolio_filter.dart';
import '../widgets/portfolio_summary.dart';
import 'add_holding_screen.dart';
import 'edit_holding_screen.dart';
import '../widgets/portfolio_pie_chart.dart';
import '../widgets/portfolio_insights.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String _searchText = '';

  PortfolioSort _sort = PortfolioSort.profit;

  Timer? _refreshTimer;

  DateTime _lastRefresh = DateTime.now();

  @override
  void initState() {
    super.initState();

    _refreshTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) {
        _refreshPortfolio(showMessage: false);
      }
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  Future<void> _refreshPortfolio({bool showMessage = false}) async {
    ref.invalidate(livePortfolioProvider);

    setState(() {
      _lastRefresh = DateTime.now();
    });

    if (showMessage && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Portfolio updated"),
          duration: Duration(seconds: 1),
        ),
      );
    }
  }

  Future<void> _deleteHolding(LiveHolding liveHolding) async {
    final confirmed =
        await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Delete Holding"),
            content: Text("Delete ${liveHolding.holding.symbol}?"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text("Cancel"),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text("Delete"),
              ),
            ],
          ),
        ) ??
        false;

    if (!confirmed) return;

    final originalIndex = ref
        .read(portfolioProvider)
        .indexOf(liveHolding.holding);

    if (originalIndex != -1) {
      await ref.read(portfolioProvider.notifier).removeHolding(originalIndex);
    }

    await _refreshPortfolio();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${liveHolding.holding.symbol} deleted")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final livePortfolio = ref.watch(livePortfolioProvider);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text("NEPSE Portfolio Tracker"),
        actions: [
          IconButton(
            tooltip: "Refresh",
            icon: const Icon(Icons.refresh),
            onPressed: () {
              _refreshPortfolio(showMessage: true);
            },
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text("Add"),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddHoldingScreen()),
          );

          if (result == true) {
            await _refreshPortfolio();
          }
        },
      ),

      body: livePortfolio.when(
        loading: () => const Center(child: CircularProgressIndicator()),

        error: (error, stack) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 72, color: Colors.red),
                  const SizedBox(height: 16),
                  const Text(
                    "Unable to load portfolio",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(error.toString(), textAlign: TextAlign.center),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    icon: const Icon(Icons.refresh),
                    label: const Text("Try Again"),
                    onPressed: () {
                      _refreshPortfolio();
                    },
                  ),
                ],
              ),
            ),
          );
        },

        data: (holdings) {
          // Apply search
          var filtered = holdings.where((item) {
            final query = _searchText.trim().toLowerCase();

            if (query.isEmpty) return true;

            return item.holding.symbol.toLowerCase().contains(query) ||
                item.holding.companyName.toLowerCase().contains(query);
          }).toList();

          // Apply sorting
          switch (_sort) {
            case PortfolioSort.profit:
              filtered.sort((a, b) => b.profitLoss.compareTo(a.profitLoss));
              break;

            case PortfolioSort.value:
              filtered.sort((a, b) => b.currentValue.compareTo(a.currentValue));
              break;

            case PortfolioSort.name:
              filtered.sort(
                (a, b) => a.holding.symbol.compareTo(b.holding.symbol),
              );
              break;

            case PortfolioSort.date:
              filtered.sort(
                (a, b) => (b.holding.buyDate ?? DateTime(1970)).compareTo(
                  a.holding.buyDate ?? DateTime(1970),
                ),
              );
              break;
          }

          final investment = filtered.fold<double>(
            0,
            (sum, item) => sum + item.investment,
          );

          final currentValue = filtered.fold<double>(
            0,
            (sum, item) => sum + item.currentValue,
          );

          final profit = currentValue - investment;

          final profitPercent = investment == 0
              ? 0
              : (profit / investment) * 100;

          return RefreshIndicator(
            onRefresh: () => _refreshPortfolio(),

            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),

              padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),

              children: [
                Card(
                  elevation: 0,
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        const Icon(Icons.schedule),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Text(
                            "Last updated: "
                            "${_lastRefresh.hour.toString().padLeft(2, '0')}:"
                            "${_lastRefresh.minute.toString().padLeft(2, '0')}:"
                            "${_lastRefresh.second.toString().padLeft(2, '0')}",
                          ),
                        ),

                        IconButton(
                          icon: const Icon(Icons.refresh),
                          onPressed: () => _refreshPortfolio(showMessage: true),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    Chip(
                      avatar: const Icon(
                        Icons.account_balance_wallet,
                        size: 18,
                      ),
                      label: Text("Holdings ${filtered.length}"),
                    ),

                    Chip(
                      avatar: Icon(
                        profit >= 0 ? Icons.trending_up : Icons.trending_down,
                        size: 18,
                        color: profit >= 0 ? Colors.green : Colors.red,
                      ),
                      label: Text("${profitPercent.toStringAsFixed(2)}%"),
                    ),

                    Chip(
                      avatar: const Icon(Icons.currency_exchange, size: 18),
                      label: Text("Rs ${currentValue.toStringAsFixed(0)}"),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                PortfolioFilter(
                  searchText: _searchText,
                  selectedSort: _sort,
                  onSearchChanged: (value) {
                    setState(() {
                      _searchText = value;
                    });
                  },
                  onSortChanged: (value) {
                    setState(() {
                      _sort = value;
                    });
                  },
                ),

                const SizedBox(height: 16),

                PortfolioSummary(holdings: filtered),

                const SizedBox(height: 20),

                PerformanceChart(
                  investment: filtered.fold(
                    0.0,
                    (sum, item) => sum + item.investment,
                  ),
                  currentValue: filtered.fold(
                    0.0,
                    (sum, item) => sum + item.currentValue,
                  ),
                ),

                PortfolioPieChart(
                  holdings: filtered,
                ),

                PortfolioInsights(
                  holdings: filtered,
                ),

                const SizedBox(height: 8),

                if (filtered.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 60),
                    child: Column(
                      children: [
                        Icon(
                          Icons.search_off,
                          size: 80,
                          color: Colors.grey.shade400,
                        ),

                        const SizedBox(height: 16),

                        const Text(
                          "No holdings found",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          "Try another search or add a new holding.",
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                else
                  ...filtered.map((liveHolding) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: HoldingCard(
                        liveHolding: liveHolding,

                        onEdit: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EditHoldingScreen(
                                index: holdings.indexOf(liveHolding),
                                holding: liveHolding.holding,
                              ),
                            ),
                          );

                          if (result == true) {
                            await _refreshPortfolio();
                          }
                        },

                        onDelete: () {
                          _deleteHolding(liveHolding);
                        },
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
