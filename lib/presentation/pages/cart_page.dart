import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/cart/cart_bloc.dart';
import '../blocs/cart/cart_state.dart';
import '../blocs/cart/cart_event.dart';
import '../blocs/order/order_bloc.dart';
import '../blocs/order/order_event.dart';
import '../blocs/order/order_state.dart';
import '../widgets/cart_item_card.dart';
import 'order_success_page.dart';
import '../../core/constants/app_constants.dart';

class CartPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(AppConstants.backgroundColor),
      appBar: AppBar(
        title: const Text('Your Cart'),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        titleTextStyle: TextStyle(
          color: const Color(AppConstants.textPrimary),
          fontSize: AppConstants.fontSizeLarge,
          fontWeight: FontWeight.w600,
        ),
        actions: [
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              if (state is CartLoaded && state.items.isNotEmpty) {
                return TextButton(
                  onPressed: () {
                    _showClearCartDialog(context);
                  },
                  child: Text(
                    'Clear',
                    style: TextStyle(
                      color: const Color(AppConstants.error),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: BlocListener<OrderBloc, OrderState>(
        listener: (context, state) {
          if (state is OrderPlaced) {
            context.read<CartBloc>().add(ClearCart());
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => OrderSuccessPage(orders: state.orders),
              ),
            );
          } else if (state is OrderError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: const Color(AppConstants.error),
              ),
            );
          }
        },
        child: BlocBuilder<CartBloc, CartState>(
          builder: (context, state) {
            if (state is CartLoading) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Color(AppConstants.primaryColor),
                  ),
                ),
              );
            }

            if (state is CartError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: const Color(AppConstants.error),
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),
                    Text(
                      'Something went wrong',
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeLarge,
                        fontWeight: FontWeight.w600,
                        color: const Color(AppConstants.textPrimary),
                      ),
                    ),
                    const SizedBox(height: AppConstants.paddingSmall),
                    Text(
                      state.message,
                      style: TextStyle(
                        fontSize: AppConstants.fontSizeMedium,
                        color: const Color(AppConstants.textSecondary),
                      ),
                    ),
                  ],
                ),
              );
            }

            if (state is CartLoaded) {
              if (state.items.isEmpty) {
                return _buildEmptyCart(context);
              }

              return Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(AppConstants.paddingLarge),
                      itemCount: state.items.length,
                      itemBuilder: (context, index) {
                        final cartItem = state.items[index];
                        return Padding(
                          padding: const EdgeInsets.only(
                            bottom: AppConstants.paddingMedium,
                          ),
                          child: CartItemCard(
                            cartItem: cartItem,
                            onIncrement: () {
                              context.read<CartBloc>().add(
                                    IncrementQuantity(cartItemId: cartItem.id),
                                  );
                            },
                            onDecrement: () {
                              context.read<CartBloc>().add(
                                    DecrementQuantity(cartItemId: cartItem.id),
                                  );
                            },
                            onRemove: () {
                              context.read<CartBloc>().add(
                                    RemoveFromCart(cartItem.id),
                                  );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  _buildCheckoutSection(context, state),
                ],
              );
            }

            return const Center(child: Text('Loading cart...'));
          },
        ),
      ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 100,
            color: const Color(AppConstants.textSecondary),
          ),
          const SizedBox(height: AppConstants.paddingLarge),
          Text(
            'Your cart is empty',
            style: TextStyle(
              fontSize: AppConstants.fontSizeXLarge,
              fontWeight: FontWeight.w600,
              color: const Color(AppConstants.textPrimary),
            ),
          ),
          const SizedBox(height: AppConstants.paddingSmall),
          Text(
            'Add some delicious items to get started',
            style: TextStyle(
              fontSize: AppConstants.fontSizeMedium,
              color: const Color(AppConstants.textSecondary),
            ),
          ),
          const SizedBox(height: AppConstants.paddingLarge),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Browse Restaurants'),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutSection(BuildContext context, CartLoaded state) {
    //  based on restaurant id (in item.menuitem) make total delivery fee, tax and total
    //   then call buildcheckoutsection with those values
    final menuItems = state.items.map((e) => e.menuItem).toList();
    late String rid;
    List orders = [];

    for (var item in menuItems) {
      rid = item.restaurantId;
      debugPrint('Processing restaurant ID: $rid');

      // Skip if order for this restaurant already exists
      if (orders.any((order) => order['restaurantId'] == rid)) {
        debugPrint('Order for restaurant $rid already exists, skipping...');
        continue;
      }

      // capture cart items with same rids
      final dfee = state.items
          .where((cartItem) => cartItem.menuItem.restaurantId == rid)
          .fold<double>(0, (sum, item) => sum + item.deliveryFee);
      debugPrint('Calculated delivery fee for restaurant $rid: $dfee');

      final tax = state.items
          .where((cartItem) => cartItem.menuItem.restaurantId == rid)
          .fold<double>(0, (sum, item) => sum + item.totalPrice * 0.1);
      debugPrint('Calculated tax for restaurant $rid: $tax');

      final total = state.items
              .where((cartItem) => cartItem.menuItem.restaurantId == rid)
              .fold<double>(0, (sum, item) => sum + item.totalPrice) +
          dfee +
          tax;
      debugPrint('Calculated total for restaurant $rid: $total');

      orders.addAll([
        {
          'restaurantId': rid,
          'deliveryFee': dfee,
          'tax': tax,
          'total': total,
        }
      ]);
      debugPrint('Order added for restaurant $rid: ${orders.last}');
    }
    debugPrint('Final orders: $orders');

    return _buildCheckoutForOrder(orders, state.items);
  }

  Widget _buildCheckoutForOrder(final List orders, final cartItems) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppConstants.radiusXLarge),
          topRight: Radius.circular(AppConstants.radiusXLarge),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            height: AppConstants.paddingXLarge * 5,
            child: ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Padding(
                  padding:
                      const EdgeInsets.only(bottom: AppConstants.paddingLarge),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Order ${index + 1} (${order['restaurantId']})',
                        style: TextStyle(
                          fontSize: AppConstants.fontSizeLarge,
                          fontWeight: FontWeight.w600,
                          color: const Color(AppConstants.textPrimary),
                        ),
                      ),
                      const SizedBox(height: AppConstants.paddingSmall),
                      _buildPriceRow('Subtotal',
                          order['total'] - order['deliveryFee'] - order['tax']),
                      _buildPriceRow('Delivery Fee', order['deliveryFee']),
                      _buildPriceRow('Tax', order['tax']),
                      const Divider(height: AppConstants.paddingLarge),
                      _buildPriceRow('Total', order['total'], isTotal: true),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: AppConstants.paddingLarge),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Grand Total',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeXLarge,
                    fontWeight: FontWeight.w700,
                    color: const Color(AppConstants.textPrimary),
                  ),
                ),
                Text(
                  '\$${orders.fold<double>(0, (sum, order) => sum + order['total']).toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeXLarge,
                    fontWeight: FontWeight.w700,
                    color: const Color(AppConstants.primaryColor),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppConstants.paddingLarge),
          BlocBuilder<OrderBloc, OrderState>(
            builder: (context, orderState) {
              return SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: orderState is OrderLoading
                      ? null
                      : () => _placeOrder(context, cartItems),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      vertical: AppConstants.paddingMedium,
                    ),
                  ),
                  child: orderState is OrderLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : Text(
                          'Place All Orders',
                          style: TextStyle(
                            fontSize: AppConstants.fontSizeLarge,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPriceRow(String label, double amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal
                  ? AppConstants.fontSizeLarge
                  : AppConstants.fontSizeMedium,
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
              color: const Color(AppConstants.textPrimary),
            ),
          ),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: isTotal
                  ? AppConstants.fontSizeLarge
                  : AppConstants.fontSizeMedium,
              fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
              color: isTotal
                  ? const Color(AppConstants.primaryColor)
                  : const Color(AppConstants.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  void _placeOrder(BuildContext context, final cartItems) {
    // For demo purposes, we'll use the first restaurant from cart items
    if (cartItems.isNotEmpty) {
      context.read<OrderBloc>().add(
            PlaceOrder(
              items: cartItems,
            ),
          );
    }
  }

  void _showClearCartDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Clear Cart'),
          content: const Text(
              'Are you sure you want to remove all items from your cart?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                context.read<CartBloc>().add(ClearCart());
                Navigator.pop(context);
              },
              child: Text(
                'Clear',
                style: TextStyle(color: const Color(AppConstants.error)),
              ),
            ),
          ],
        );
      },
    );
  }
}
