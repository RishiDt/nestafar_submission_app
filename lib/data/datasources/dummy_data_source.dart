import '../models/restaurant_model.dart';
import '../models/menu_item_model.dart';
import '../../core/constants/app_constants.dart';

class DummyDataSource {
  static const List<RestaurantModel> _restaurants = [
    RestaurantModel(
      id: 'r1',
      name: 'Spice Garden',
      description: 'Authentic Indian cuisine with traditional spices',
      imageUrl:
          'https://images.jdmagicbox.com/v2/comp/mumbai/y6/022pxx22.xx22.230304114750.w1y6/catalogue/the-spice-garden-family-restaurant-kamothe-navi-mumbai-restaurants-8qv4ru5vun.jpg',
      rating: 4.5,
      deliveryTime: 25,
      deliveryFee: 2.99,
      categories: ['Indian', 'Vegetarian', 'Spicy'],
      menuItems: [
        MenuItemModel(
          restaurantId: 'r1',
          restaurantName: 'Spice Garden',
          id: 'm1',
          name: 'Butter Chicken',
          description: 'Creamy tomato-based curry with tender chicken pieces',
          price: 14.99,
          imageUrl:
              'https://images.pexels.com/photos/2474661/pexels-photo-2474661.jpeg?auto=compress&cs=tinysrgb&w=440',
          category: 'Main Course',
          isSpicy: true,
        ),
        MenuItemModel(
          id: 'm2',
          restaurantId: 'r1',
          restaurantName: 'Spice Garden',
          name: 'Paneer Tikka Masala',
          description: 'Grilled cottage cheese in rich, creamy tomato gravy',
          price: 12.99,
          imageUrl:
              'https://images.pexels.com/photos/2474658/pexels-photo-2474658.jpeg?auto=compress&cs=tinysrgb&w=440',
          category: 'Main Course',
          isVegetarian: true,
        ),
        MenuItemModel(
          id: 'm3',
          restaurantId: 'r1',
          restaurantName: 'Spice Garden',
          name: 'Garlic Naan',
          description: 'Fresh-baked bread with garlic and herbs',
          price: 3.99,
          imageUrl:
              'https://images.pexels.com/photos/5560763/pexels-photo-5560763.jpeg?auto=compress&cs=tinysrgb&w=440',
          category: 'Breads',
          isVegetarian: true,
        ),
        MenuItemModel(
          id: 'm4',
          restaurantId: 'r1',
          restaurantName: 'Spice Garden',
          name: 'Veg Fried Rice',
          description:
              'Veg fried rice is a popular Asian recipe made with cooked rice stir-fried with various vegetables and seasoned with soy sauce, aromatics, and spices.',
          price: 16.99,
          imageUrl:
              'https://shwetainthekitchen.com/wp-content/uploads/2023/06/veg-fried-rice.jpg',
          category: 'Rice',
          isSpicy: false,
        ),
      ],
    ),
    RestaurantModel(
      id: 'r2',
      name: 'Pizza Palace',
      description: 'Wood-fired pizzas with fresh ingredients',
      imageUrl:
          'https://images.pexels.com/photos/905847/pexels-photo-905847.jpeg?auto=compress&cs=tinysrgb&w=440',
      rating: 4.3,
      deliveryTime: 20,
      deliveryFee: 1.99,
      categories: ['Italian', 'Pizza', 'Fast Food'],
      menuItems: [
        MenuItemModel(
          id: 'm5',
          restaurantId: 'r2',
          restaurantName: 'Pizza Palace',
          name: 'Margherita Pizza',
          description: 'Classic pizza with tomato sauce, mozzarella, and basil',
          price: 11.99,
          imageUrl:
              'https://images.pexels.com/photos/315755/pexels-photo-315755.jpeg?auto=compress&cs=tinysrgb&w=440',
          category: 'Pizza',
          isVegetarian: true,
        ),
        MenuItemModel(
          id: 'm6',
          restaurantId: 'r2',
          restaurantName: 'Pizza Palace',
          name: 'Pepperoni Pizza',
          description: 'Traditional pizza topped with spicy pepperoni',
          price: 13.99,
          imageUrl:
              'https://images.pexels.com/photos/708587/pexels-photo-708587.jpeg?auto=compress&cs=tinysrgb&w=440',
          category: 'Pizza',
        ),
        MenuItemModel(
          id: 'm7',
          restaurantId: 'r2',
          restaurantName: 'Pizza Palace',
          name: 'Caesar Salad',
          description:
              'Fresh romaine lettuce with parmesan and caesar dressing',
          price: 8.99,
          imageUrl:
              'https://images.pexels.com/photos/1213710/pexels-photo-1213710.jpeg?auto=compress&cs=tinysrgb&w=440',
          category: 'Salads',
          isVegetarian: true,
        ),
        MenuItemModel(
          id: 'm8',
          restaurantId: 'r2',
          restaurantName: 'Pizza Palace',
          name: 'Garlic Bread',
          description: 'Crispy bread with garlic butter and herbs',
          price: 4.99,
          imageUrl:
              'https://images.pexels.com/photos/4109111/pexels-photo-4109111.jpeg?auto=compress&cs=tinysrgb&w=440',
          category: 'Appetizers',
          isVegetarian: true,
        ),
      ],
    ),
    RestaurantModel(
      id: 'r3',
      name: 'Healthy Bites',
      description: 'Fresh, organic, and healthy meal options',
      imageUrl:
          'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg?auto=compress&cs=tinysrgb&w=440',
      rating: 4.7,
      deliveryTime: 15,
      deliveryFee: 2.49,
      categories: ['Healthy', 'Organic', 'Vegan'],
      menuItems: [
        MenuItemModel(
          id: 'm9',
          restaurantId: 'r3',
          restaurantName: 'Healthy Bites',
          name: 'Quinoa Bowl',
          description: 'Nutritious quinoa with fresh vegetables and avocado',
          price: 10.99,
          imageUrl:
              'https://images.pexels.com/photos/1640777/pexels-photo-1640777.jpeg?auto=compress&cs=tinysrgb&w=440',
          category: 'Bowls',
          isVegetarian: true,
          isVegan: true,
        ),
        MenuItemModel(
          id: 'm10',
          restaurantId: 'r3',
          restaurantName: 'Healthy Bites',
          name: 'Green Smoothie',
          description: 'Refreshing blend of spinach, apple, and banana',
          price: 6.99,
          imageUrl:
              'https://images.pexels.com/photos/1092730/pexels-photo-1092730.jpeg?auto=compress&cs=tinysrgb&w=440',
          category: 'Beverages',
          isVegetarian: true,
          isVegan: true,
        ),
        MenuItemModel(
          id: 'm11',
          restaurantId: 'r3',
          restaurantName: 'Healthy Bites',
          name: 'Grilled Chicken Salad',
          description: 'Mixed greens with grilled chicken and vinaigrette',
          price: 12.99,
          imageUrl:
              'https://images.pexels.com/photos/1059905/pexels-photo-1059905.jpeg?auto=compress&cs=tinysrgb&w=440',
          category: 'Salads',
        ),
        MenuItemModel(
          id: 'm12',
          restaurantId: 'r3',
          restaurantName: 'Healthy Bites',
          name: 'Acai Bowl',
          description:
              'Antioxidant-rich acai topped with fresh fruits and granola',
          price: 9.99,
          imageUrl:
              'https://images.pexels.com/photos/1092730/pexels-photo-1092730.jpeg?auto=compress&cs=tinysrgb&w=440',
          category: 'Bowls',
          isVegetarian: true,
        ),
      ],
    ),
  ];

  Future<List<RestaurantModel>> getRestaurants() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return List.from(_restaurants);
  }

  Future<RestaurantModel?> getRestaurantById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _restaurants.firstWhere((restaurant) => restaurant.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<List<MenuItemModel>> getMenuItemsByCategory(
      String restaurantId, String category) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final restaurant = await getRestaurantById(restaurantId);
    if (restaurant == null) return [];

    return restaurant.menuItems
        .where((item) => item.category == category)
        .toList();
  }
}
