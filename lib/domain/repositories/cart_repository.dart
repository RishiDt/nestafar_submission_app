import '../entities/cart_item.dart';

abstract class CartRepository {
  Future<List<CartItem>> getCartItems();
  Future<void> addItemToCart(CartItem item);
  Future<void> updateCartItem(CartItem item);
  Future<void> removeItemFromCart(String itemId);
  Future<void> clearCart();
  Future<int> getCartItemCount();
  Future<double> getCartTotal();
}