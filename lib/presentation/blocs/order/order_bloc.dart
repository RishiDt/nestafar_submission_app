import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/order_repository.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final OrderRepository _repository;

  OrderBloc(this._repository) : super(OrderInitial()) {
    on<PlaceOrder>(_onPlaceOrder);
    on<LoadOrderHistory>(_onLoadOrderHistory);
    on<LoadOrderDetails>(_onLoadOrderDetails);
  }

  Future<void> _onPlaceOrder(
    PlaceOrder event,
    Emitter<OrderState> emit,
  ) async {
    try {
      emit(OrderLoading());
      final orders = await _repository.placeOrder(
        items: event.items,
      );
      emit(OrderPlaced(orders));
    } catch (e) {
      emit(OrderError('Failed to place order: ${e.toString()}'));
    }
  }

  Future<void> _onLoadOrderHistory(
    LoadOrderHistory event,
    Emitter<OrderState> emit,
  ) async {
    try {
      emit(OrderLoading());
      final orders = await _repository.getOrderHistory();
      emit(OrderHistoryLoaded(orders));
    } catch (e) {
      emit(OrderError('Failed to load order history: ${e.toString()}'));
    }
  }

  Future<void> _onLoadOrderDetails(
    LoadOrderDetails event,
    Emitter<OrderState> emit,
  ) async {
    try {
      emit(OrderLoading());
      final order = await _repository.getOrderById(event.orderId);
      if (order != null) {
        emit(OrderDetailsLoaded(order));
      } else {
        emit(const OrderError('Order not found'));
      }
    } catch (e) {
      emit(OrderError('Failed to load order details: ${e.toString()}'));
    }
  }
}
