import 'package:equatable/equatable.dart';
import 'menu_item.dart';

class CartItem extends Equatable {
  final String id;
  final double deliveryFee;
  final MenuItem menuItem;
  final int quantity;
  final double totalPrice;
  final String? specialInstructions;

  const CartItem({
    required this.id,
    required this.deliveryFee,
    required this.menuItem,
    required this.quantity,
    required this.totalPrice,
    this.specialInstructions,
  });

  CartItem copyWith({
    String? id,
    double? deliveryFee,
    MenuItem? menuItem,
    int? quantity,
    double? totalPrice,
    String? specialInstructions,
  }) {
    return CartItem(
      id: id ?? this.id,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      menuItem: menuItem ?? this.menuItem,
      quantity: quantity ?? this.quantity,
      totalPrice:
          totalPrice ?? (this.menuItem.price * (quantity ?? this.quantity)),
      specialInstructions: specialInstructions ?? this.specialInstructions,
    );
  }

  @override
  List<Object?> get props => [
        id,
        menuItem,
        quantity,
        totalPrice,
        specialInstructions,
      ];
}
