import 'package:flutter/material.dart';
import '../../domain/entities/cart_item.dart';
import '../../core/constants/app_constants.dart';

class CartItemCard extends StatelessWidget {
  final CartItem cartItem;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  const CartItemCard({
    Key? key,
    required this.cartItem,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildItemImage(),
              const SizedBox(width: AppConstants.paddingMedium),
              Expanded(
                child: _buildItemInfo(),
              ),
              _buildQuantityControls(),
            ],
          ),
          if (cartItem.specialInstructions != null) ...[
            const SizedBox(height: AppConstants.paddingSmall),
            _buildSpecialInstructions(),
          ],
        ],
      ),
    );
  }

  Widget _buildItemImage() {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        image: DecorationImage(
          image: NetworkImage(cartItem.menuItem.imageUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildItemInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          cartItem.menuItem.name,
          style: TextStyle(
            fontSize: AppConstants.fontSizeMedium,
            fontWeight: FontWeight.w600,
            color: const Color(AppConstants.textPrimary),
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          cartItem.menuItem.restaurantName,
          style: TextStyle(
            fontSize: AppConstants.fontSizeSmall,
            color: const Color(AppConstants.textSecondary),
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        Text(
          '\$${cartItem.menuItem.price.toStringAsFixed(2)} each',
          style: TextStyle(
            fontSize: AppConstants.fontSizeSmall,
            color: const Color(AppConstants.textSecondary),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '\$${cartItem.totalPrice.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: AppConstants.fontSizeMedium,
            fontWeight: FontWeight.w700,
            color: const Color(AppConstants.primaryColor),
          ),
        ),
      ],
    );
  }

  Widget _buildQuantityControls() {
    return Column(
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: onDecrement,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(AppConstants.backgroundColor),
                  borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                ),
                child: const Icon(
                  Icons.remove,
                  size: 16,
                  color: Color(AppConstants.textPrimary),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                cartItem.quantity.toString(),
                style: TextStyle(
                  fontSize: AppConstants.fontSizeMedium,
                  fontWeight: FontWeight.w600,
                  color: const Color(AppConstants.textPrimary),
                ),
              ),
            ),
            GestureDetector(
              onTap: onIncrement,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: const Color(AppConstants.primaryColor),
                  borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                ),
                child: const Icon(
                  Icons.add,
                  size: 16,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.paddingSmall),
        GestureDetector(
          onTap: onRemove,
          child: Text(
            'Remove',
            style: TextStyle(
              fontSize: AppConstants.fontSizeSmall,
              color: const Color(AppConstants.error),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSpecialInstructions() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.paddingSmall),
      decoration: BoxDecoration(
        color: const Color(AppConstants.backgroundColor),
        borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
      ),
      child: Text(
        'Special instructions: ${cartItem.specialInstructions}',
        style: TextStyle(
          fontSize: AppConstants.fontSizeSmall,
          fontStyle: FontStyle.italic,
          color: const Color(AppConstants.textSecondary),
        ),
      ),
    );
  }
}
