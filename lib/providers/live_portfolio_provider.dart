import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/holding.dart';
import '../models/stock_price.dart';
import '../services/api_service.dart';
import 'portfolio_provider.dart';

class LiveHolding {
  final Holding holding;
  final StockPrice? stock;

  const LiveHolding({
    required this.holding,
    this.stock,
  });

  double get investment =>
      holding.quantity * holding.buyPrice;

  double get currentValue {
    if (stock == null) {
      return investment;
    }

    return holding.quantity * stock!.ltp;
  }

  double get profitLoss =>
      currentValue - investment;

  double get returnPercentage {
    if (investment == 0) {
      return 0;
    }

    return (profitLoss / investment) * 100;
  }
}


final apiServiceProvider = Provider<ApiService>(
      (ref) => ApiService(),
);


final livePortfolioProvider =
FutureProvider<List<LiveHolding>>(
      (ref) async {
    final holdings =
    ref.watch(portfolioProvider);

    final api =
    ref.read(apiServiceProvider);

    final List<LiveHolding> result = [];

    for (final holding in holdings) {
      try {
        final stock =
        await api.fetchStockPrice(
          holding.symbol,
        );

        result.add(
          LiveHolding(
            holding: holding,
            stock: stock,
          ),
        );
      } catch (_) {
        result.add(
          LiveHolding(
            holding: holding,
          ),
        );
      }
    }

    return result;
  },
);