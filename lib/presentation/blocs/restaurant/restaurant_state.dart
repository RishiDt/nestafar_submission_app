import 'package:equatable/equatable.dart';
import '../../../domain/entities/restaurant.dart';

abstract class RestaurantState extends Equatable {
  const RestaurantState();

  @override
  List<Object?> get props => [];
}

class RestaurantInitial extends RestaurantState {}

class RestaurantLoading extends RestaurantState {}

class RestaurantLoaded extends RestaurantState {
  final List<Restaurant> restaurants;
  final List<Restaurant> filteredRestaurants;

  const RestaurantLoaded({
    required this.restaurants,
    required this.filteredRestaurants,
  });

  @override
  List<Object?> get props => [restaurants, filteredRestaurants];
}

class RestaurantDetailsLoaded extends RestaurantState {
  final Restaurant restaurant;

  const RestaurantDetailsLoaded(this.restaurant);

  @override
  List<Object?> get props => [restaurant];
}

class RestaurantError extends RestaurantState {
  final String message;

  const RestaurantError(this.message);

  @override
  List<Object?> get props => [message];
}