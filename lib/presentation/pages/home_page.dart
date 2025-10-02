import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food_ordering_app/presentation/blocs/observer.dart';
import '../blocs/restaurant/restaurant_bloc.dart';
import '../blocs/restaurant/restaurant_state.dart';
import '../blocs/cart/cart_bloc.dart';
import '../blocs/cart/cart_state.dart';
import '../blocs/cart/cart_event.dart';
import '../widgets/restaurant_card.dart';
import '../widgets/search_bar_widget.dart';
import 'cart_page.dart';
import '../../core/constants/app_constants.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<CartBloc>().add(LoadCart());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(AppConstants.backgroundColor),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: AppConstants.paddingMedium),
            SearchBarWidget(),
            const SizedBox(height: AppConstants.paddingLarge),
            Expanded(
              child: _buildRestaurantList(),
            ),
          ],
        ),
      ),
      floatingActionButton: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          if (state is CartLoaded && state.items.isNotEmpty) {
            return FloatingActionButton.extended(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CartPage()),
                );
              },
              backgroundColor: const Color(AppConstants.primaryColor),
              icon: const Icon(Icons.shopping_cart, color: Colors.white),
              label: Text(
                '${state.totalItemCount} items | \$${state.totalPrice.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good Morning!',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeMedium,
                    color: const Color(AppConstants.textSecondary),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'What would you like to eat?',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeXXLarge,
                    fontWeight: FontWeight.w700,
                    color: const Color(AppConstants.textPrimary),
                  ),
                ),
              ],
            ),
          ),
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              final itemCount = state is CartLoaded ? state.totalItemCount : 0;
              return Stack(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CartPage()),
                      );
                    },
                    icon: Icon(
                      Icons.shopping_cart_outlined,
                      size: 28,
                      color: const Color(AppConstants.textPrimary),
                    ),
                  ),
                  if (itemCount > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Color(AppConstants.primaryColor),
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: Text(
                          itemCount > 99 ? '99+' : itemCount.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRestaurantList() {
    return BlocBuilder<RestaurantBloc, RestaurantState>(
      builder: (context, state) {
        if (state is RestaurantLoading) {
          return const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                Color(AppConstants.primaryColor),
              ),
            ),
          );
        }

        if (state is RestaurantError) {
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
                  'Oops! Something went wrong',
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
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        if (state is RestaurantLoaded) {
          if (state.filteredRestaurants.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.restaurant_outlined,
                    size: 64,
                    color: const Color(AppConstants.textSecondary),
                  ),
                  const SizedBox(height: AppConstants.paddingMedium),
                  Text(
                    'No restaurants found',
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeLarge,
                      fontWeight: FontWeight.w600,
                      color: const Color(AppConstants.textPrimary),
                    ),
                  ),
                  const SizedBox(height: AppConstants.paddingSmall),
                  Text(
                    'Try adjusting your search',
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeMedium,
                      color: const Color(AppConstants.textSecondary),
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingLarge,
            ),
            itemCount: state.filteredRestaurants.length,
            itemBuilder: (context, index) {
              final restaurant = state.filteredRestaurants[index];
              return Padding(
                padding: const EdgeInsets.only(
                  bottom: AppConstants.paddingMedium,
                ),
                child: RestaurantCard(restaurant: restaurant),
              );
            },
          );
        }

        return const Center(child: Text('Welcome to Food Ordering App'));
      },
    );
  }
}
