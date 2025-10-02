import 'package:equatable/equatable.dart';
import 'package:food_ordering_app/data/models/order_model.dart';
import 'cart_item.dart';

class Order extends Equatable {
  final String id;
  final List<CartItem> items;
  final double subtotal;
  final double deliveryFee;
  final double tax;
  final double total;
  final OrderStatus status;
  final DateTime orderTime;
  final DateTime? estimatedDeliveryTime;
  final String restaurantId;
  final String restaurantName;

  const Order({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.deliveryFee,
    required this.tax,
    required this.total,
    required this.status,
    required this.orderTime,
    this.estimatedDeliveryTime,
    required this.restaurantId,
    required this.restaurantName,
  });

  @override
  List<Object?> get props => [
        id,
        items,
        subtotal,
        deliveryFee,
        tax,
        total,
        status,
        orderTime,
        estimatedDeliveryTime,
        restaurantId,
        restaurantName,
      ];
}
