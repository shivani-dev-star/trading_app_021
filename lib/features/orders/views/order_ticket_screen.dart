import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trading_app_021/data/repositories/portfolio_repository.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/stock_model.dart';
import '../viewmodels/order_viewmodel.dart';

class OrderTicketScreen extends StatefulWidget {
  const OrderTicketScreen({super.key});

  @override
  State<OrderTicketScreen> createState() => _OrderTicketScreenState();
}

class _OrderTicketScreenState extends State<OrderTicketScreen> {
  late final StockModel stock;
  late final OrderViewModel controller;
  late final TextEditingController quantityController;

  @override
  void initState() {
    super.initState();

    stock = Get.arguments as StockModel;
    controller = Get.put(OrderViewModel());
    controller.reset();

    quantityController = TextEditingController(text: '1');
  }

  @override
  void dispose() {
    quantityController.dispose();
    Get.delete<OrderViewModel>();
    super.dispose();
  }

  String formatPrice(int paise) {
    return '₹${(paise / 100).toStringAsFixed(2)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order Ticket')),
      body: SafeArea(
        child: Obx(() {
          final isBuy = controller.isBuy.value;
          final qty = controller.quantity.value;
        
          final totalValue = stock.pricePaise * qty;
        
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Stock information
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        stock.companyName,
                        style: const TextStyle(color: AppColors.secondaryText),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        stock.symbol,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Market Price (LTP)',
                        style: TextStyle(color: AppColors.secondaryText),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        formatPrice(stock.pricePaise),
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
        
                const SizedBox(height: 25),
        
                const Text(
                  'Order Type',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
        
                const SizedBox(height: 12),
        
                // Buy / Sell buttons
                Row(
                  children: [
                    Expanded(
                      child: _sideButton(
                        title: 'BUY',
                        selected: isBuy,
                        color: AppColors.primary,
                        onTap: controller.selectBuy,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _sideButton(
                        title: 'SELL',
                        selected: !isBuy,
                        color: AppColors.loss,
                        onTap: controller.selectSell,
                      ),
                    ),
                  ],
                ),
        
                const SizedBox(height: 28),
        
                const Text(
                  'Quantity',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
        
                const SizedBox(height: 12),
        
                // Quantity selector
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          controller.decreaseQuantity();
                          quantityController.text = controller.quantity.value
                              .toString();
                        },
                        icon: const Icon(Icons.remove),
                      ),
                      Expanded(
                        child: TextField(
                          controller: quantityController,
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            filled: false,
                            hintText: 'Enter quantity',
                          ),
                          onChanged: controller.updateQuantity,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          controller.increaseQuantity();
                          quantityController.text = controller.quantity.value
                              .toString();
                        },
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                ),
        
                const SizedBox(height: 28),
        
                // Order summary
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      _summaryRow('Order Type', isBuy ? 'Buy' : 'Sell'),
                      const SizedBox(height: 15),
                      _summaryRow('Quantity', '$qty Shares'),
                      const SizedBox(height: 15),
                      _summaryRow(
                        'Price per Share',
                        formatPrice(stock.pricePaise),
                      ),
                      const Divider(height: 28, color: AppColors.border),
                      _summaryRow(
                        'Estimated Value',
                        formatPrice(totalValue),
                        isBold: true,
                      ),
                    ],
                  ),
                ),
        
                const SizedBox(height: 28),
        
                _summaryRow(
                  'Available Balance',
                  formatPrice(Get.find<PortfolioRepository>().walletBalancePaise),
                ),
        
                const SizedBox(height: 25),
        
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isBuy ? AppColors.primary : AppColors.loss,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
        
                    onPressed: controller.isProcessing.value
                        ? null
                        : () {
                            controller.placeOrder(stock);
                          },
                    child: Text(
                      isBuy ? 'PLACE BUY ORDER' : 'PLACE SELL ORDER',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _sideButton({
    required String title,
    required bool selected,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? color : AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: selected ? Colors.white : color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _summaryRow(String title, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(color: AppColors.secondaryText)),
        Text(
          value,
          style: TextStyle(
            color: AppColors.white,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
            fontSize: isBold ? 17 : 14,
          ),
        ),
      ],
    );
  }
}
