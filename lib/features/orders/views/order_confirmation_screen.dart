
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/stock_model.dart';

class OrderConfirmationScreen extends StatelessWidget {
  const OrderConfirmationScreen({super.key});

  String formatPrice(int paise) {
    return '₹${(paise / 100).toStringAsFixed(2)}';
  }

  @override
  Widget build(BuildContext context) {
    final args = Get.arguments as Map<String, dynamic>;

    final StockModel stock = args['stock'];
    final bool isBuy = args['isBuy'];
    final int quantity = args['quantity'];
    final int executionPricePaise = args['executionPricePaise'];
    final int totalValuePaise =
        executionPricePaise * quantity;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Confirmation'),
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 35),
        
              Container(
                height: 85,
                width: 85,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_circle,
                  color: AppColors.primary,
                  size: 60,
                ),
              ),
        
              const SizedBox(height: 20),
        
              const Text(
                'Order Submitted!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
        
              const SizedBox(height: 8),
        
              const Text(
                'Your order details are shown below.',
                style: TextStyle(
                  color: AppColors.secondaryText,
                ),
              ),
        
              const SizedBox(height: 35),
        
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    _detailRow('Stock', stock.symbol),
                    _detailRow(
                      'Company',
                      stock.companyName,
                    ),
                    _detailRow(
                      'Order Type',
                      isBuy ? 'BUY' : 'SELL',
                      valueColor: isBuy
                          ? AppColors.primary
                          : AppColors.loss,
                    ),
                    _detailRow(
                      'Quantity',
                      '$quantity Shares',
                    ),
                    _detailRow(
                      'Execution Price',
                      formatPrice(executionPricePaise),
                    ),
                    const Divider(
                      color: AppColors.border,
                      height: 30,
                    ),
                    _detailRow(
                      'Total Amount',
                      formatPrice(totalValuePaise),
                      isBold: true,
                    ),
                  ],
                ),
              ),
        
              const Spacer(),
        
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    Get.until((route) => route.isFirst);
                  },
                  child: const Text(
                    'BACK TO HOME',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(
    String title,
    String value, {
    Color? valueColor,
    bool isBold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.secondaryText,
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: TextStyle(
                color: valueColor ?? AppColors.white,
                fontWeight:
                    isBold ? FontWeight.bold : FontWeight.w600,
                fontSize: isBold ? 18 : 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
