
import 'package:flutter/material.dart';

import '../../../data/models/stock_model.dart';
import '../../../core/theme/app_colors.dart';

class StockPriceTile extends StatefulWidget {
  final StockModel stock;
  final VoidCallback? onTap;

  const StockPriceTile({
    super.key,
    required this.stock,
    this.onTap,
  });

  @override
  State<StockPriceTile> createState() => _StockPriceTileState();
}

class _StockPriceTileState extends State<StockPriceTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flashController;

  Color _flashColor = Colors.transparent;

  @override
  void initState() {
    super.initState();

    _flashController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
  }

  @override
  void didUpdateWidget(covariant StockPriceTile oldWidget) {
    super.didUpdateWidget(oldWidget);

    final oldPrice = oldWidget.stock.pricePaise;
    final newPrice = widget.stock.pricePaise;

    if (newPrice > oldPrice) {
      _showFlash(AppColors.profit);
    } else if (newPrice < oldPrice) {
      _showFlash(AppColors.loss);
    }
  }

  void _showFlash(Color color) {
    _flashColor = color;
    _flashController.forward(from: 0);
  }

  @override
  void dispose() {
    _flashController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stock = widget.stock;
    final isProfit = stock.changePaise >= 0;

    return InkWell(
      onTap: widget.onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.background,
              child: Text(
                stock.symbol[0],
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stock.symbol,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    stock.companyName,
                    style: const TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AnimatedBuilder(
                  animation: _flashController,
                  builder: (context, child) {
                    final flashOpacity =
                        (1 - _flashController.value) * 0.35;

                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: _flashColor.withValues(alpha: flashOpacity),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: child,
                    );
                  },
                  child: Text(
                    '₹${(stock.pricePaise / 100).toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Roboto',
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '${isProfit ? '+' : ''}${stock.changePercent.toStringAsFixed(2)}%',
                  style: TextStyle(
                    color: isProfit
                        ? AppColors.profit
                        : AppColors.loss,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(width: 8),
            const Icon(
              Icons.chevron_right,
              color: AppColors.secondaryText,
            ),
          ],
        ),
      ),
    );
  }
}
