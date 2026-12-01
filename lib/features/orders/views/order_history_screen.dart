
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trading_app_021/core/theme/app_text_styles.dart';

import '../../../core/theme/app_colors.dart';
import '../viewmodels/order_history_viewmodel.dart';
import '../widgets/order_summary_card.dart';

class OrderHistoryScreen extends StatelessWidget {
  const OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OrderHistoryViewModel());

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title:  Text('Order History', style: AppTextStyles.heading,),
      ),
      body: Obx(() {
        if (controller.orders.isEmpty) {
          return const Center(
            child: Text(
              'No orders yet',
              style: TextStyle(
                color: AppColors.secondaryText,
                fontSize: 16,
              ),
            ),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: controller.orders.length,
          separatorBuilder: (_, __) =>
              const SizedBox(height: 12),
          itemBuilder: (context, index) {
            return OrderSummaryCard(
              order: controller.orders[index],
            );
          },
        );
      }),
    );
  }
}
