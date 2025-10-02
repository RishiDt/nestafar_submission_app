import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../../domain/repositories/cart_repository.dart';
import '../../../domain/entities/cart_item.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CartRepository _repository;
  final _uuid = const Uuid();

  CartBloc(this._repository) : super(CartInitial()) {
    on<LoadCart>(_onLoadCart);
    on<AddToCart>(_onAddToCart);
    on<UpdateCartItem>(_onUpdateCartItem);
    on<RemoveFromCart>(_onRemoveFromCart);
    on<ClearCart>(_onClearCart);
    on<IncrementQuantity>(_onIncrementQuantity);
    on<DecrementQuantity>(_onDecrementQuantity);
  }

  Future<void> _onLoadCart(
    LoadCart event,
    Emitter<CartState> emit,
  ) async {
    try {
      emit(CartLoading());
      final items = await _repository.getCartItems();
      final totalCount = await _repository.getCartItemCount();
      final totalPrice = await _repository.getCartTotal();

      emit(CartLoaded(
        items: items,
        totalItemCount: totalCount,
        totalPrice: totalPrice,
      ));
    } catch (e) {
      emit(CartError('Failed to load cart: ${e.toString()}'));
    }
  }

  Future<void> _onAddToCart(
    AddToCart event,
    Emitter<CartState> emit,
  ) async {
    try {
      final cartItem = CartItem(
        id: _uuid.v4(),
        deliveryFee: event.deliveryFee,
        menuItem: event.menuItem,
        quantity: event.quantity,
        totalPrice: event.menuItem.price * event.quantity,
      );

      await _repository.addItemToCart(cartItem);
      add(LoadCart());
    } catch (e) {
      emit(CartError('Failed to add item to cart: ${e.toString()}'));
    }
  }

  Future<void> _onUpdateCartItem(
    UpdateCartItem event,
    Emitter<CartState> emit,
  ) async {
    try {
      await _repository.updateCartItem(event.cartItem);
      add(LoadCart());
    } catch (e) {
      emit(CartError('Failed to update cart item: ${e.toString()}'));
    }
  }

  Future<void> _onRemoveFromCart(
    RemoveFromCart event,
    Emitter<CartState> emit,
  ) async {
    try {
      await _repository.removeItemFromCart(event.cartItemId);
      add(LoadCart());
    } catch (e) {
      emit(CartError('Failed to remove item from cart: ${e.toString()}'));
    }
  }

  Future<void> _onClearCart(
    ClearCart event,
    Emitter<CartState> emit,
  ) async {
    try {
      await _repository.clearCart();
      add(LoadCart());
    } catch (e) {
      emit(CartError('Failed to clear cart: ${e.toString()}'));
    }
  }

  Future<void> _onIncrementQuantity(
    IncrementQuantity event,
    Emitter<CartState> emit,
  ) async {
    final currentState = state;
    if (currentState is CartLoaded) {
      try {
        final item = currentState.items.firstWhere((item) {
          if (event.menuItemId != null) {
            return (item.menuItem.id == event.menuItemId);
          } else {
            return (item.id == event.cartItemId);
          }
        });
        final updatedItem = item.copyWith(quantity: item.quantity + 1);
        await _repository.updateCartItem(updatedItem);
        add(LoadCart());
      } catch (e) {
        emit(CartError('Failed to increment quantity: ${e.toString()}'));
      }
    }
  }

  Future<void> _onDecrementQuantity(
    DecrementQuantity event,
    Emitter<CartState> emit,
  ) async {
    final currentState = state;
    if (currentState is CartLoaded) {
      try {
        final item = currentState.items.firstWhere((item) {
          if (event.menuItemId != null) {
            return (item.menuItem.id == event.menuItemId);
          } else {
            return (item.id == event.cartItemId);
          }
        });

        if (item.quantity > 1) {
          final updatedItem = item.copyWith(quantity: item.quantity - 1);
          await _repository.updateCartItem(updatedItem);
        } else {
          await _repository.removeItemFromCart(item.id);
        }
        add(LoadCart());
      } catch (e) {
        emit(CartError('Failed to decrement quantity: ${e.toString()}'));
      }
    }
  }
}
