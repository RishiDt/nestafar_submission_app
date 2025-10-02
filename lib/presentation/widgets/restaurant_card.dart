import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/restaurant.dart';
import '../pages/restaurant_detail_page.dart';
import '../../core/constants/app_constants.dart';

class RestaurantCard extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantCard({Key? key, required this.restaurant}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            transitionDuration:
                const Duration(milliseconds: 1200), // 👈 2s instead of 300ms
            pageBuilder: (_, __, ___) =>
                RestaurantDetailPage(restaurant: restaurant),
          ),
          // MaterialPageRoute(
          //   builder: (context) => RestaurantDetailPage(restaurant: restaurant),
          // ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRestaurantImage(),
            _buildRestaurantInfo(),
          ],
        ),
      ),
    );
  }

  Widget _buildRestaurantImage() {
    return Stack(
      children: [
        Hero(
          tag: 'restaurant_${restaurant.id}',
          child: Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppConstants.radiusLarge),
                topRight: Radius.circular(AppConstants.radiusLarge),
              ),
              image: DecorationImage(
                image: NetworkImage(restaurant.imageUrl),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        if (!restaurant.isOpen)
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(AppConstants.radiusLarge),
                topRight: Radius.circular(AppConstants.radiusLarge),
              ),
              color: Colors.black.withOpacity(0.6),
            ),
            child: const Center(
              child: Text(
                'CLOSED',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        Positioned(
          top: AppConstants.paddingMedium,
          right: AppConstants.paddingMedium,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingSmall,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.star,
                  size: 16,
                  color: Color(AppConstants.warning),
                ),
                const SizedBox(width: 2),
                Text(
                  restaurant.rating.toString(),
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeSmall,
                    fontWeight: FontWeight.w600,
                    color: const Color(AppConstants.textPrimary),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRestaurantInfo() {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            restaurant.name,
            style: TextStyle(
              fontSize: AppConstants.fontSizeLarge,
              fontWeight: FontWeight.w700,
              color: const Color(AppConstants.textPrimary),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            restaurant.description,
            style: TextStyle(
              fontSize: AppConstants.fontSizeMedium,
              color: const Color(AppConstants.textSecondary),
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: AppConstants.paddingSmall),
          Wrap(
            spacing: 8,
            children: restaurant.categories.take(3).map((category) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.paddingSmall,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color:
                      const Color(AppConstants.primaryColor).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                ),
                child: Text(
                  category,
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeSmall,
                    color: const Color(AppConstants.primaryColor),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: AppConstants.paddingMedium),
          Row(
            children: [
              Icon(
                Icons.access_time,
                size: 16,
                color: const Color(AppConstants.textSecondary),
              ),
              const SizedBox(width: 4),
              Text(
                '${restaurant.deliveryTime} min',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeSmall,
                  color: const Color(AppConstants.textSecondary),
                ),
              ),
              const SizedBox(width: AppConstants.paddingMedium),
              Icon(
                Icons.delivery_dining,
                size: 16,
                color: const Color(AppConstants.textSecondary),
              ),
              const SizedBox(width: 4),
              Text(
                '\$${restaurant.deliveryFee.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeSmall,
                  color: const Color(AppConstants.textSecondary),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
