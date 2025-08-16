import 'package:equatable/equatable.dart';
import '../../data/models/order_model.dart';

abstract class OrdersEvent extends Equatable {
  @override
  List<Object?> get props => [];
}
class LoadOrders extends OrdersEvent {}
class UpdateOrderStatus extends OrdersEvent {
  final String orderId;
  final OrderStatus next;
  UpdateOrderStatus(this.orderId, this.next);
  @override
  List<Object?> get props => [orderId, next];
}
