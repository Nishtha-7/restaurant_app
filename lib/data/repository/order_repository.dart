import '../models/order_model.dart';
import '../providers/mock_data_provider.dart';

class OrdersRepository {
  Future<List<OrderModel>> getOrders() async {
    await Future.delayed(const Duration(milliseconds: 250));
    return List<OrderModel>.from(MockDataProvider.orders);
  }

  Future<List<OrderModel>> updateStatus(String orderId, OrderStatus next) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final idx = MockDataProvider.orders.indexWhere((o) => o.id == orderId);
    if (idx != -1) {
      MockDataProvider.orders[idx] = MockDataProvider.orders[idx].copyWith(status: next);
    }
    return List<OrderModel>.from(MockDataProvider.orders);
  }
}
