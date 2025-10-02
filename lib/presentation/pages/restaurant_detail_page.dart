import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/restaurant.dart';
import '../blocs/cart/cart_bloc.dart';
import '../blocs/cart/cart_event.dart';
import '../widgets/menu_item_card.dart';
import '../widgets/cart_summary_bar.dart';
import '../../core/constants/app_constants.dart';

class RestaurantDetailPage extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantDetailPage({Key? key, required this.restaurant})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final categories =
        restaurant.menuItems.map((item) => item.category).toSet().toList();

    return Scaffold(
      backgroundColor: const Color(AppConstants.backgroundColor),
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: _buildRestaurantInfo(),
          ),
          SliverToBoxAdapter(
            child: _buildCategoriesAndMenu(categories, context),
          ),
        ],
      ),
      bottomNavigationBar: const CartSummaryBar(),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 250,
      pinned: true,
      backgroundColor: Colors.white,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.arrow_back, color: Colors.black),
        ),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Hero(
          tag: 'restaurant_${restaurant.id}',
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(restaurant.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.3),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRestaurantInfo() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            restaurant.name,
            style: TextStyle(
              fontSize: AppConstants.fontSizeTitle,
              fontWeight: FontWeight.w700,
              color: const Color(AppConstants.textPrimary),
            ),
          ),
          const SizedBox(height: AppConstants.paddingSmall),
          Text(
            restaurant.description,
            style: TextStyle(
              fontSize: AppConstants.fontSizeMedium,
              color: const Color(AppConstants.textSecondary),
            ),
          ),
          const SizedBox(height: AppConstants.paddingMedium),
          Row(
            children: [
              _buildInfoChip(
                icon: Icons.star,
                text: restaurant.rating.toString(),
                color: const Color(AppConstants.warning),
              ),
              const SizedBox(width: AppConstants.paddingMedium),
              _buildInfoChip(
                icon: Icons.access_time,
                text: '${restaurant.deliveryTime} min',
                color: const Color(AppConstants.textSecondary),
              ),
              const SizedBox(width: AppConstants.paddingMedium),
              _buildInfoChip(
                icon: Icons.delivery_dining,
                text: '\$${restaurant.deliveryFee.toStringAsFixed(2)}',
                color: const Color(AppConstants.success),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String text,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.paddingMedium,
        vertical: AppConstants.paddingSmall,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: AppConstants.fontSizeSmall,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesAndMenu(
      List<String> categories, BuildContext context) {
    return Column(
      children: categories.map((category) {
        final categoryItems = restaurant.menuItems
            .where((item) => item.category == category)
            .toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              color: const Color(AppConstants.backgroundColor),
              child: Text(
                category,
                style: TextStyle(
                  fontSize: AppConstants.fontSizeLarge,
                  fontWeight: FontWeight.w700,
                  color: const Color(AppConstants.textPrimary),
                ),
              ),
            ),
            Container(
              color: Colors.white,
              child: Column(
                children: categoryItems.map((menuItem) {
                  return MenuItemCard(
                    menuItem: menuItem,
                    onAddToCart: (item, quantity) {
                      context.read<CartBloc>().add(
                            AddToCart(item,
                                quantity: quantity,
                                deliveryFee: restaurant.deliveryFee),
                          );
                    },
                  );
                }).toList(),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}
