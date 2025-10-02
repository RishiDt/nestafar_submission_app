import 'package:food_ordering_app/domain/entities/menu_item.dart';
import 'package:uuid/uuid.dart';
import '../../domain/repositories/order_repository.dart';
import '../../domain/entities/order.dart';
import '../../domain/entities/cart_item.dart';
import '../models/order_model.dart';
import '../models/cart_item_model.dart';
import '../models/menu_item_model.dart';

class OrderRepositoryImpl implements OrderRepository {
  final List<OrderModel> _orders = [];
  final _uuid = const Uuid();

  @override
  Future<List<Order>> placeOrder({
    required List<CartItem> items,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    // for each restaurant of menuitems create a separate order

    final menuItems = items.map((e) => e.menuItem).toList();

    late String rid;

    for (var item in menuItems) {
      print('Menu Item: ${item.name}, Restaurant ID: ${item.restaurantId}');
      rid = item.restaurantId;
      _orders.add(OrderModel.fromCart(
        id: _uuid.v4(),
        cartItems: items
            .where((cartItem) => cartItem.menuItem.restaurantId == rid)
            .map(_mapCartItemEntityToModel)
            .toList(),
        deliveryFee: items
            .where((cartItem) => cartItem.menuItem.restaurantId == rid)
            .fold(0, (sum, item) => sum + item.deliveryFee),
        restaurantId: rid,
        restaurantName: item.restaurantName,
      ));
      // remove the items that have been added to the order
      items.removeWhere((cartItem) => cartItem.menuItem.restaurantId == rid);
    }

    return _orders.map(_mapOrderModelToEntity).toList();
  }

  @override
  Future<Order?> getOrderById(String orderId) async {
    await Future.delayed(const Duration(milliseconds: 300));

    try {
      final orderModel = _orders.firstWhere((order) => order.id == orderId);
      return _mapOrderModelToEntity(orderModel);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Order>> getOrderHistory() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _orders.map(_mapOrderModelToEntity).toList();
  }

  Order _mapOrderModelToEntity(OrderModel model) {
    return Order(
      id: model.id,
      items: model.items.map(_mapCartItemModelToEntity).toList(),
      subtotal: model.subtotal,
      deliveryFee: model.deliveryFee,
      tax: model.tax,
      total: model.total,
      status: model.status,
      orderTime: model.orderTime,
      estimatedDeliveryTime: model.estimatedDeliveryTime,
      restaurantId: model.restaurantId,
      restaurantName: model.restaurantName,
    );
  }

  CartItemModel _mapCartItemEntityToModel(CartItem entity) {
    return CartItemModel(
      id: entity.id,
      deliveryFee: entity.deliveryFee,
      menuItem: MenuItemModel(
        restaurantId: entity.menuItem.restaurantId,
        restaurantName: entity.menuItem.restaurantName,
        id: entity.menuItem.id,
        name: entity.menuItem.name,
        description: entity.menuItem.description,
        price: entity.menuItem.price,
        imageUrl: entity.menuItem.imageUrl,
        category: entity.menuItem.category,
        isVegetarian: entity.menuItem.isVegetarian,
        isVegan: entity.menuItem.isVegan,
        isSpicy: entity.menuItem.isSpicy,
        allergens: entity.menuItem.allergens,
        isAvailable: entity.menuItem.isAvailable,
      ),
      quantity: entity.quantity,
      totalPrice: entity.totalPrice,
      specialInstructions: entity.specialInstructions,
    );
  }

  CartItem _mapCartItemModelToEntity(CartItemModel model) {
    return CartItem(
      id: model.id,
      deliveryFee: model.deliveryFee,
      menuItem: MenuItem(
        restaurantId: model.menuItem.restaurantId,
        restaurantName: model.menuItem.restaurantName,
        id: model.menuItem.id,
        name: model.menuItem.name,
        description: model.menuItem.description,
        price: model.menuItem.price,
        imageUrl: model.menuItem.imageUrl,
        category: model.menuItem.category,
        isVegetarian: model.menuItem.isVegetarian,
        isVegan: model.menuItem.isVegan,
        isSpicy: model.menuItem.isSpicy,
        allergens: model.menuItem.allergens,
        isAvailable: model.menuItem.isAvailable,
      ),
      quantity: model.quantity,
      totalPrice: model.totalPrice,
      specialInstructions: model.specialInstructions,
    );
  }
}
