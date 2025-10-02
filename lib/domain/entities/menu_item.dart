import 'package:equatable/equatable.dart';

class MenuItem extends Equatable {
  final String id;
  final String restaurantId;
  final String restaurantName;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final bool isVegetarian;
  final bool isVegan;
  final bool isSpicy;
  final List<String> allergens;
  final bool isAvailable;

  const MenuItem({
    required this.id,
    required this.restaurantId,
    required this.restaurantName,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.isVegetarian = false,
    this.isVegan = false,
    this.isSpicy = false,
    this.allergens = const [],
    this.isAvailable = true,
  });

  @override
  List<Object?> get props => [
        id,
        restaurantId,
        restaurantName,
        name,
        description,
        price,
        imageUrl,
        category,
        isVegetarian,
        isVegan,
        isSpicy,
        allergens,
        isAvailable,
      ];
}
