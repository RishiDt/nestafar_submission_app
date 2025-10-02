import '../../domain/repositories/cart_repository.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/entities/menu_item.dart';
import '../models/cart_item_model.dart';
import '../models/menu_item_model.dart';

class CartRepositoryImpl implements CartRepository {
  final List<CartItemModel> _cartItems = [];

  @override
  Future<List<CartItem>> getCartItems() async {
    return _cartItems.map(_mapCartItemModelToEntity).toList();
  }

  @override
  Future<void> addItemToCart(CartItem item) async {
    // Check if item already exists in cart
    final existingIndex = _cartItems.indexWhere(
      (cartItem) => cartItem.menuItem.id == item.menuItem.id,
    );

    if (existingIndex != -1) {
      // Update existing item quantity
      final existingItem = _cartItems[existingIndex];
      final newQuantity = existingItem.quantity + item.quantity;
      _cartItems[existingIndex] = existingItem.copyWith(
        quantity: newQuantity,
        totalPrice: existingItem.menuItem.price * newQuantity,
      );
    } else {
      // Add new item
      _cartItems.add(_mapCartItemEntityToModel(item));
    }
  }

  @override
  Future<void> updateCartItem(CartItem item) async {
    final index = _cartItems.indexWhere((cartItem) => cartItem.id == item.id);
    if (index != -1) {
      _cartItems[index] = _mapCartItemEntityToModel(item);
    }
  }

  @override
  Future<void> removeItemFromCart(String itemId) async {
    _cartItems.removeWhere((item) => item.id == itemId);
  }

  @override
  Future<void> clearCart() async {
    _cartItems.clear();
  }

  @override
  Future<int> getCartItemCount() async {
    return _cartItems.fold<int>(0, (sum, item) => sum + item.quantity);
  }

  @override
  Future<double> getCartTotal() async {
    return _cartItems.fold<double>(0, (sum, item) => sum + item.totalPrice);
  }

  CartItem _mapCartItemModelToEntity(CartItemModel model) {
    return CartItem(
      id: model.id,
      deliveryFee: model.deliveryFee,
      menuItem: _mapMenuItemModelToEntity(model.menuItem),
      quantity: model.quantity,
      totalPrice: model.totalPrice,
      specialInstructions: model.specialInstructions,
    );
  }

  CartItemModel _mapCartItemEntityToModel(CartItem entity) {
    return CartItemModel(
      id: entity.id,
      deliveryFee: entity.deliveryFee,
      menuItem: _mapMenuItemEntityToModel(entity.menuItem),
      quantity: entity.quantity,
      totalPrice: entity.totalPrice,
      specialInstructions: entity.specialInstructions,
    );
  }

  MenuItem _mapMenuItemModelToEntity(MenuItemModel model) {
    return MenuItem(
      restaurantId: model.restaurantId,
      restaurantName: model.restaurantName,
      id: model.id,
      name: model.name,
      description: model.description,
      price: model.price,
      imageUrl: model.imageUrl,
      category: model.category,
      isVegetarian: model.isVegetarian,
      isVegan: model.isVegan,
      isSpicy: model.isSpicy,
      allergens: model.allergens,
      isAvailable: model.isAvailable,
    );
  }

  MenuItemModel _mapMenuItemEntityToModel(MenuItem entity) {
    return MenuItemModel(
      restaurantId: entity.restaurantId,
      restaurantName: entity.restaurantName,
      id: entity.id,
      name: entity.name,
      description: entity.description,
      price: entity.price,
      imageUrl: entity.imageUrl,
      category: entity.category,
      isVegetarian: entity.isVegetarian,
      isVegan: entity.isVegan,
      isSpicy: entity.isSpicy,
      allergens: entity.allergens,
      isAvailable: entity.isAvailable,
    );
  }
}
