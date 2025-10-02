import '../entities/order.dart';
import '../entities/cart_item.dart';

abstract class OrderRepository {
  Future<List<Order>> placeOrder({
    required List<CartItem> items,
  });
  Future<Order?> getOrderById(String orderId);
  Future<List<Order>> getOrderHistory();
}
