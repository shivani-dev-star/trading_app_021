
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:trading_app_021/main.dart';
import 'package:trading_app_021/core/services/storage_service.dart';
import 'package:trading_app_021/data/repositories/portfolio_repository.dart';
import 'package:trading_app_021/features/market/viewmodels/market_viewmodel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});

    await StorageService.init();

    final portfolioRepository = PortfolioRepository();
    await portfolioRepository.loadData();

    Get.put<PortfolioRepository>(
      portfolioRepository,
      permanent: true,
    );
  });

  testWidgets('Trading app builds successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const TradingApp());
    await tester.pump();

    expect(find.byType(TradingApp), findsOneWidget);

    // Dispose the app widget tree.
    await tester.pumpWidget(const SizedBox.shrink());

    // Stop the market feed timer.
    if (Get.isRegistered<MarketViewModel>()) {
      await Get.delete<MarketViewModel>(force: true);
    }

     Get.reset();
  });
}
