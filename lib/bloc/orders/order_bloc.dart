import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repository/order_repository.dart';
import 'order_event.dart';
import 'order_state.dart';


class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  final OrdersRepository repo;
  OrdersBloc(this.repo) : super(OrdersLoading()) {
    on<LoadOrders>(_load);
    on<UpdateOrderStatus>(_update);
    add(LoadOrders());
  }

  Future<void> _load(LoadOrders e, Emitter<OrdersState> emit) async {
    emit(OrdersLoading());
    try {
      final orders = await repo.getOrders();
      emit(OrdersLoaded(orders));
    } catch (err) {
      emit(OrdersError(err.toString()));
    }
  }

  Future<void> _update(UpdateOrderStatus e, Emitter<OrdersState> emit) async {
    try {
      final orders = await repo.updateStatus(e.orderId, e.next);
      emit(OrdersLoaded(orders));
    } catch (err) {
      emit(OrdersError(err.toString()));
    }
  }
}
