import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_ordering_app/presentation/blocs/cart/cart_bloc.dart';
import 'package:food_ordering_app/presentation/blocs/cart/cart_event.dart';
import '../../domain/entities/menu_item.dart';
import '../../core/constants/app_constants.dart';

class MenuItemCard extends StatefulWidget {
  final MenuItem menuItem;
  final Function(MenuItem, int) onAddToCart;

  const MenuItemCard({
    Key? key,
    required this.menuItem,
    required this.onAddToCart,
  }) : super(key: key);

  @override
  _MenuItemCardState createState() => _MenuItemCardState();
}

class _MenuItemCardState extends State<MenuItemCard> {
  int quantity = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: const Color(AppConstants.backgroundColor),
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMenuItemImage(),
          const SizedBox(width: AppConstants.paddingMedium),
          Expanded(
            child: _buildMenuItemInfo(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItemImage() {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        image: DecorationImage(
          image: NetworkImage(widget.menuItem.imageUrl),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _buildMenuItemInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                widget.menuItem.name,
                style: TextStyle(
                  fontSize: AppConstants.fontSizeMedium,
                  fontWeight: FontWeight.w600,
                  color: const Color(AppConstants.textPrimary),
                ),
              ),
            ),
            _buildDietaryIcons(),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          widget.menuItem.description,
          style: TextStyle(
            fontSize: AppConstants.fontSizeSmall,
            color: const Color(AppConstants.textSecondary),
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: AppConstants.paddingSmall),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '\$${widget.menuItem.price.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: AppConstants.fontSizeMedium,
                fontWeight: FontWeight.w700,
                color: const Color(AppConstants.primaryColor),
              ),
            ),
            _buildQuantitySelector(),
          ],
        ),
      ],
    );
  }

  Widget _buildDietaryIcons() {
    return Row(
      children: [
        if (widget.menuItem.isVegetarian)
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: const Color(AppConstants.success),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.eco,
              size: 10,
              color: Colors.white,
            ),
          ),
        if (widget.menuItem.isSpicy) ...[
          const SizedBox(width: 4),
          const Icon(
            Icons.local_fire_department,
            size: 16,
            color: Color(AppConstants.error),
          ),
        ],
      ],
    );
  }

  Widget _buildQuantitySelector() {
    if (quantity == 0) {
      return ElevatedButton(
        onPressed: widget.menuItem.isAvailable
            ? () {
                setState(() {
                  quantity = 1;
                });
                widget.onAddToCart(widget.menuItem, 1);
              }
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(AppConstants.primaryColor),
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.paddingMedium,
            vertical: AppConstants.paddingSmall,
          ),
          minimumSize: const Size(60, 32),
        ),
        child: Text(
          widget.menuItem.isAvailable ? 'ADD' : 'N/A',
          style: TextStyle(
            fontSize: AppConstants.fontSizeSmall,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: const Color(AppConstants.primaryColor),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () {
              if (quantity > 0) {
                context.read<CartBloc>().add(
                      DecrementQuantity(menuItemId: widget.menuItem.id),
                    );
                setState(() {
                  quantity--;
                });
              }
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              child: const Icon(
                Icons.remove,
                size: 16,
                color: Colors.white,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              quantity.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              context.read<CartBloc>().add(
                    IncrementQuantity(menuItemId: widget.menuItem.id),
                  );
              setState(() {
                quantity++;
              });
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              child: const Icon(
                Icons.add,
                size: 16,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
