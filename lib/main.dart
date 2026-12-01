import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trading_app_021/core/services/storage_service.dart';
import 'package:trading_app_021/data/repositories/portfolio_repository.dart';
import 'package:trading_app_021/features/holdings/views/holdings_screen.dart';

import 'core/theme/app_theme.dart';
import 'bindings/initial_binding.dart';

import 'features/market/views/market_screen.dart';
import 'features/watchlist/views/watchlist_screen.dart';
import 'features/orders/views/order_history_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await StorageService.init();

  final portfolioRepository = PortfolioRepository();
  await portfolioRepository.loadData();
  

  Get.put(
    portfolioRepository,
    permanent: true,
  );

  runApp(const TradingApp());
}

class TradingApp extends StatelessWidget {
  const TradingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Trading App',
      theme: AppTheme.darkTheme,
      initialBinding: InitialBinding(),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Widget> screens = const [
    MarketScreen(),
    WatchlistScreen(),
     HoldingsScreen(),
    OrderHistoryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.show_chart),
            label: 'Market',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            label: 'Watchlist',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_balance_wallet_outlined),
            label: 'Holdings',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long),
            label: 'Orders',
          ),
        ],
      ),
    );
  }
}
