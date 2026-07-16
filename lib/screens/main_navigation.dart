import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'market_screen.dart';
import 'watchlist_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const MarketScreen(),
    const WatchlistScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],

      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,

        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.account_balance_wallet),
            label: "Portfolio",
          ),
          NavigationDestination(
            icon: Icon(Icons.show_chart),
            label: "Market",
          ),
          NavigationDestination(
            icon: Icon(Icons.star),
            label: "Watchlist",
          ),
        ],
      ),
    );
  }
}
