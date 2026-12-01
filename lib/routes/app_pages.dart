import 'package:flutter/material.dart';

import '../features/holdings/views/holdings_screen.dart';
import '../features/market/views/market_screen.dart';
import '../features/orders/views/order_confirmation_screen.dart';
import '../features/orders/views/order_ticket_screen.dart';
import '../features/watchlist/views/watchlist_screen.dart';
import 'app_routes.dart';

class AppPages {
  static Map<String, WidgetBuilder> get routes => {
        AppRoutes.market: (_) => const MarketScreen(),
        AppRoutes.watchlist: (_) => const WatchlistScreen(),
        AppRoutes.orderTicket: (_) => const OrderTicketScreen(),
        AppRoutes.orderConfirmation: (_) => const OrderConfirmationScreen(),
        AppRoutes.holdings: (_) => const HoldingsScreen(),
      };

  const AppPages._();
}
