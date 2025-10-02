import 'package:equatable/equatable.dart';
import '../../../domain/entities/cart_item.dart';

abstract class OrderEvent extends Equatable {
  const OrderEvent();

  @override
  List<Object?> get props => [];
}

class PlaceOrder extends OrderEvent {
  final List<CartItem> items;

  const PlaceOrder({
    required this.items,
  });

  @override
  List<Object?> get props => [items];
}

class LoadOrderHistory extends OrderEvent {}

class LoadOrderDetails extends OrderEvent {
  final String orderId;

  const LoadOrderDetails(this.orderId);

  @override
  List<Object?> get props => [orderId];
}
