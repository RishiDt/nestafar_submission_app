import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/restaurant_repository.dart';
import 'restaurant_event.dart';
import 'restaurant_state.dart';

class RestaurantBloc extends Bloc<RestaurantEvent, RestaurantState> {
  final RestaurantRepository _repository;

  RestaurantBloc(this._repository) : super(RestaurantInitial()) {
    on<LoadRestaurants>(_onLoadRestaurants);
    on<LoadRestaurantDetails>(_onLoadRestaurantDetails);
    on<FilterRestaurants>(_onFilterRestaurants);
  }

  Future<void> _onLoadRestaurants(
    LoadRestaurants event,
    Emitter<RestaurantState> emit,
  ) async {
    try {
      emit(RestaurantLoading());
      final restaurants = await _repository.getRestaurants();
      emit(RestaurantLoaded(
        restaurants: restaurants,
        filteredRestaurants: restaurants,
      ));
    } catch (e) {
      emit(RestaurantError('Failed to load restaurants: ${e.toString()}'));
    }
  }

  Future<void> _onLoadRestaurantDetails(
    LoadRestaurantDetails event,
    Emitter<RestaurantState> emit,
  ) async {
    try {
      emit(RestaurantLoading());
      final restaurant = await _repository.getRestaurantById(event.restaurantId);
      if (restaurant != null) {
        emit(RestaurantDetailsLoaded(restaurant));
      } else {
        emit(const RestaurantError('Restaurant not found'));
      }
    } catch (e) {
      emit(RestaurantError('Failed to load restaurant details: ${e.toString()}'));
    }
  }

  Future<void> _onFilterRestaurants(
    FilterRestaurants event,
    Emitter<RestaurantState> emit,
  ) async {
    final currentState = state;
    if (currentState is RestaurantLoaded) {
      final query = event.query.toLowerCase();
      final filteredRestaurants = currentState.restaurants.where((restaurant) {
        return restaurant.name.toLowerCase().contains(query) ||
            restaurant.description.toLowerCase().contains(query) ||
            restaurant.categories.any((category) => 
                category.toLowerCase().contains(query));
      }).toList();

      emit(RestaurantLoaded(
        restaurants: currentState.restaurants,
        filteredRestaurants: filteredRestaurants,
      ));
    }
  }
}