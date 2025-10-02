import 'package:equatable/equatable.dart';
import '../../../domain/entities/cart_item.dart';
import '../../../domain/entities/menu_item.dart';

abstract class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class LoadCart extends CartEvent {}

class AddToCart extends CartEvent {
  final MenuItem menuItem;
  final int quantity;
  final double deliveryFee;

  const AddToCart(this.menuItem,
      {this.quantity = 1, required this.deliveryFee});

  @override
  List<Object?> get props => [menuItem, quantity];
}

class UpdateCartItem extends CartEvent {
  final CartItem cartItem;

  const UpdateCartItem(this.cartItem);

  @override
  List<Object?> get props => [cartItem];
}

class RemoveFromCart extends CartEvent {
  final String cartItemId;

  const RemoveFromCart(this.cartItemId);

  @override
  List<Object?> get props => [cartItemId];
}

class ClearCart extends CartEvent {}

class IncrementQuantity extends CartEvent {
  final String? menuItemId;
  final String? cartItemId;

  const IncrementQuantity({this.menuItemId, this.cartItemId});

  @override
  List<Object?> get props => [menuItemId];
}

class DecrementQuantity extends CartEvent {
  final String? menuItemId;
  final String? cartItemId;

  const DecrementQuantity({this.menuItemId, this.cartItemId});

  @override
  List<Object?> get props => [menuItemId];
}
