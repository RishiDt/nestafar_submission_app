import '../../domain/repositories/restaurant_repository.dart';
import '../../domain/entities/restaurant.dart';
import '../../domain/entities/menu_item.dart';
import '../datasources/dummy_data_source.dart';
import '../models/restaurant_model.dart';
import '../models/menu_item_model.dart';

class RestaurantRepositoryImpl implements RestaurantRepository {
  final DummyDataSource dataSource;

  RestaurantRepositoryImpl(this.dataSource);

  @override
  Future<List<Restaurant>> getRestaurants() async {
    final restaurantModels = await dataSource.getRestaurants();
    return restaurantModels.map(_mapRestaurantModelToEntity).toList();
  }

  @override
  Future<Restaurant?> getRestaurantById(String id) async {
    final restaurantModel = await dataSource.getRestaurantById(id);
    return restaurantModel != null
        ? _mapRestaurantModelToEntity(restaurantModel)
        : null;
  }

  @override
  Future<List<MenuItem>> getMenuItemsByCategory(
      String restaurantId, String category) async {
    final menuItemModels =
        await dataSource.getMenuItemsByCategory(restaurantId, category);
    return menuItemModels.map(_mapMenuItemModelToEntity).toList();
  }

  Restaurant _mapRestaurantModelToEntity(RestaurantModel model) {
    return Restaurant(
      id: model.id,
      name: model.name,
      description: model.description,
      imageUrl: model.imageUrl,
      rating: model.rating,
      deliveryTime: model.deliveryTime,
      deliveryFee: model.deliveryFee,
      categories: model.categories,
      menuItems: model.menuItems.map(_mapMenuItemModelToEntity).toList(),
      isOpen: model.isOpen,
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
}
