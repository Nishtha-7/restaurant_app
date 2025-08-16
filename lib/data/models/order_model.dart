import 'package:equatable/equatable.dart';
import 'menu_item_model.dart';

enum OrderStatus { newOrder, preparing, ready, completed }

class OrderLine extends Equatable {
  final MenuItemModel item;
  final int qty;
  const OrderLine(this.item, this.qty);
  @override
  List<Object?> get props => [item, qty];
}

class OrderModel extends Equatable {
  final String id;
  final String customerName;
  final String address;
  final DateTime createdAt;
  final OrderStatus status;
  final List<OrderLine> lines;

  const OrderModel({
    required this.id,
    required this.customerName,
    required this.address,
    required this.createdAt,
    required this.status,
    required this.lines,
  });

  double get total =>
      lines.fold(0, (sum, l) => sum + l.item.price * l.qty);

  OrderModel copyWith({OrderStatus? status}) => OrderModel(
    id: id,
    customerName: customerName,
    address: address,
    createdAt: createdAt,
    status: status ?? this.status,
    lines: lines,
  );

  @override
  List<Object?> get props => [id, customerName, address, createdAt, status, lines];
}
