import '../entities/restaurant.dart';
import '../entities/menu_item.dart';

abstract class RestaurantRepository {
  Future<List<Restaurant>> getRestaurants();
  Future<Restaurant?> getRestaurantById(String id);
  Future<List<MenuItem>> getMenuItemsByCategory(String restaurantId, String category);
}