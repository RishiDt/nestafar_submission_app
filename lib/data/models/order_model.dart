import 'package:equatable/equatable.dart';
import 'cart_item_model.dart';

enum OrderStatus {
  pending,
  confirmed,
  preparing,
  outForDelivery,
  delivered,
  cancelled,
}

class OrderModel extends Equatable {
  final String id;
  final List<CartItemModel> items;
  final double subtotal;
  final double deliveryFee;
  final double tax;
  final double total;
  final OrderStatus status;
  final DateTime orderTime;
  final DateTime? estimatedDeliveryTime;
  final String restaurantId;
  final String restaurantName;

  const OrderModel({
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

  factory OrderModel.fromCart({
    required String id,
    required List<CartItemModel> cartItems,
    required double deliveryFee,
    required String restaurantId,
    required String restaurantName,
  }) {
    final subtotal = cartItems.fold<double>(
      0,
      (sum, item) => sum + item.totalPrice,
    );
    final tax = subtotal * 0.1; // 10% tax
    final total = subtotal + deliveryFee + tax;
    final orderTime = DateTime.now();
    final estimatedDeliveryTime = orderTime.add(const Duration(minutes: 30));

    return OrderModel(
      id: id,
      items: cartItems,
      subtotal: subtotal,
      deliveryFee: deliveryFee,
      tax: tax,
      total: total,
      status: OrderStatus.pending,
      orderTime: orderTime,
      estimatedDeliveryTime: estimatedDeliveryTime,
      restaurantId: restaurantId,
      restaurantName: restaurantName,
    );
  }

  OrderModel copyWith({
    String? id,
    List<CartItemModel>? items,
    double? subtotal,
    double? deliveryFee,
    double? tax,
    double? total,
    OrderStatus? status,
    DateTime? orderTime,
    DateTime? estimatedDeliveryTime,
    String? restaurantId,
    String? restaurantName,
  }) {
    return OrderModel(
      id: id ?? this.id,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      tax: tax ?? this.tax,
      total: total ?? this.total,
      status: status ?? this.status,
      orderTime: orderTime ?? this.orderTime,
      estimatedDeliveryTime:
          estimatedDeliveryTime ?? this.estimatedDeliveryTime,
      restaurantId: restaurantId ?? this.restaurantId,
      restaurantName: restaurantName ?? this.restaurantName,
    );
  }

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
