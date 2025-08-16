import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/orders/order_bloc.dart';
import '../../bloc/orders/order_event.dart';
import '../../data/models/order_model.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;
  const OrderCard({super.key, required this.order});

  OrderStatus _next(OrderStatus s) {
    switch (s) {
      case OrderStatus.newOrder: return OrderStatus.preparing;
      case OrderStatus.preparing: return OrderStatus.ready;
      case OrderStatus.ready: return OrderStatus.completed;
      case OrderStatus.completed: return OrderStatus.completed;
    }
  }

  String _label(OrderStatus s) {
    switch (s) {
      case OrderStatus.newOrder: return 'Accept';
      case OrderStatus.preparing: return 'Mark Ready';
      case OrderStatus.ready: return 'Complete';
      case OrderStatus.completed: return 'Completed';
    }
  }

  @override
  Widget build(BuildContext context) {
    final time = TimeOfDay.fromDateTime(order.createdAt).format(context);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(
            children: [
              Text('#${order.id}', style: const TextStyle(fontWeight: FontWeight.w700)),
              const Spacer(),
              Text(time, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
          const SizedBox(height: 6),
          Text(order.customerName, style: Theme.of(context).textTheme.titleMedium),
          Text(order.address, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 8),
          ...order.lines.map((l) => Text('• ${l.item.name} × ${l.qty}')),
          const SizedBox(height: 8),
          Row(
            children: [
              Text('₹${order.total.toStringAsFixed(0)}',
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              const Spacer(),
              ElevatedButton(
                onPressed: order.status == OrderStatus.completed ? null : () {
                  context.read<OrdersBloc>().add(UpdateOrderStatus(order.id, _next(order.status)));
                },
                child: Text(_label(order.status)),
              ),
            ],
          ),
        ]),
      ),
    );
  }
}
