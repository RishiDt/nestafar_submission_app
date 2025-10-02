import 'package:equatable/equatable.dart';
import 'menu_item_model.dart';

class CartItemModel extends Equatable {
  final String id;
  final double deliveryFee;
  final MenuItemModel menuItem;
  final int quantity;
  final double totalPrice;
  final String? specialInstructions;

  const CartItemModel({
    required this.id,
    required this.deliveryFee,
    required this.menuItem,
    required this.quantity,
    required this.totalPrice,
    this.specialInstructions,
  });

  factory CartItemModel.fromMenuItemModel(
    MenuItemModel menuItem, {
    int quantity = 1,
    String? specialInstructions,
  }) {
    return CartItemModel(
      id: '${menuItem.id}_${DateTime.now().millisecondsSinceEpoch}',
      deliveryFee: 0.0,
      menuItem: menuItem,
      quantity: quantity,
      totalPrice: menuItem.price * quantity,
      specialInstructions: specialInstructions,
    );
  }

  CartItemModel copyWith({
    String? id,
    double? deliveryFee,
    MenuItemModel? menuItem,
    int? quantity,
    double? totalPrice,
    String? specialInstructions,
  }) {
    return CartItemModel(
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
