import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/orders/order_bloc.dart';
import '../../bloc/orders/order_event.dart';
import '../../bloc/orders/order_state.dart';
import '../../data/models/order_model.dart';
import '../widgets/order_card.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});
  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> with SingleTickerProviderStateMixin {
  late final TabController _tab;

  @override
  void initState() {
    super.initState();
    _tab = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final statuses = [
      OrderStatus.newOrder, OrderStatus.preparing,
      OrderStatus.ready, OrderStatus.completed
    ];
    final labels = ['New', 'Preparing', 'Ready', 'Done'];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: const Text('Orders'),
        bottom: TabBar(controller: _tab, tabs: labels.map((t) => Tab(text: t)).toList()),
      ),
      body: BlocBuilder<OrdersBloc, OrdersState>(
        builder: (context, state) {
          if (state is OrdersLoading) return const Center(child: CircularProgressIndicator());
          if (state is OrdersError) return Center(child: Text(state.message));
          final orders = (state as OrdersLoaded).orders;

          return TabBarView(
            controller: _tab,
            children: statuses.map((s) {
              final list = orders.where((o) => o.status == s).toList();
              if (list.isEmpty) {
                return const Center(child: Text('Nothing here yet'));
              }
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: list.length,
                itemBuilder: (_, i) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: OrderCard(order: list[i]),
                ),
              );
            }).toList(),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.read<OrdersBloc>().add(LoadOrders()),
        icon: const Icon(Icons.refresh),
        label: const Text('Refresh'),
      ),
    );
  }
}
