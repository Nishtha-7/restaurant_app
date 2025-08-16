import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/orders/order_bloc.dart';
import '../../bloc/orders/order_state.dart';
import '../../data/models/order_model.dart';
import '../widgets/stat_chip.dart';
import '../widgets/order_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  int _count(List<OrderModel> orders, OrderStatus s) =>
      orders.where((o) => o.status == s).length;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text('Dashboard'),
        actions: [
          IconButton(onPressed: () => Navigator.pushNamed(context, '/orders'),
              icon: const Icon(Icons.receipt_long)),
          IconButton(onPressed: () => Navigator.pushNamed(context, '/menu'),
              icon: const Icon(Icons.restaurant)),
          IconButton(onPressed: () => Navigator.pushNamed(context, '/profile'),
              icon: const Icon(Icons.person_outline)),
        ],
      ),
      body: BlocBuilder<OrdersBloc, OrdersState>(
        builder: (context, state) {
          if (state is OrdersLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is OrdersError) {
            return Center(child: Text(state.message));
          }
          final orders = (state as OrdersLoaded).orders;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Today', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              Row(
                children: [
                  StatChip(label: 'New', value: _count(orders, OrderStatus.newOrder).toString()),
                  const SizedBox(width: 8),
                  StatChip(label: 'Preparing', value: _count(orders, OrderStatus.preparing).toString()),
                  const SizedBox(width: 8),
                  StatChip(label: 'Ready', value: _count(orders, OrderStatus.ready).toString()),
                ],
              ),
              const SizedBox(height: 16),
              Text('New orders', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              ...orders
                  .where((o) => o.status == OrderStatus.newOrder)
                  .map((o) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: OrderCard(order: o),
              )),
            ],
          );
        },
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.red,

        selectedIndex: 0,
        onDestinationSelected: (i) {
          if (i == 1) Navigator.pushNamed(context, '/orders');
          if (i == 2) Navigator.pushNamed(context, '/menu');
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_filled), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.receipt_long), label: 'Orders'),
          NavigationDestination(icon: Icon(Icons.restaurant), label: 'Menu'),
        ],
      ),
    );
  }
}
