
import 'package:get/get.dart';

import '../../../data/models/order_model.dart';
import '../../../data/repositories/portfolio_repository.dart';

class OrderHistoryViewModel extends GetxController {
  final orders = <OrderModel>[].obs;

  final repository = Get.find<PortfolioRepository>();

  @override
  void onInit() {
    super.onInit();
    loadOrders();
  }

  void loadOrders() {
    orders.assignAll(repository.orders);
  }
}
