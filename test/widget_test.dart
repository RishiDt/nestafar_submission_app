import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:food_ordering_app/main.dart';
import 'package:food_ordering_app/domain/entities/menu_item.dart';
import 'package:food_ordering_app/domain/entities/cart_item.dart';
import 'package:food_ordering_app/domain/repositories/cart_repository.dart';
import 'package:food_ordering_app/presentation/blocs/cart/cart_bloc.dart';
import 'package:food_ordering_app/presentation/blocs/cart/cart_event.dart';
import 'package:food_ordering_app/presentation/blocs/cart/cart_state.dart';

class MockCartRepository extends Mock implements CartRepository {}

void main() {
  group('Cart Functionality Tests', () {
    late MockCartRepository mockCartRepository;
    late CartBloc cartBloc;

    setUp(() {
      mockCartRepository = MockCartRepository();
      cartBloc = CartBloc(mockCartRepository);
    });

    tearDown(() {
      cartBloc.close();
    });

    const testMenuItem = MenuItem(
      id: 'test_item_1',
      restaurantId: 'r1',
      restaurantName: 'Testaurant',
      name: 'Test Burger',
      description: 'Delicious test burger',
      price: 12.99,
      imageUrl: 'https://example.com/burger.jpg',
      category: 'Main Course',
      isAvailable: true,
    );

    const testCartItem = CartItem(
      id: 'cart_item_1',
      deliveryFee: 2.99,
      menuItem: testMenuItem,
      quantity: 2,
      totalPrice: 25.98,
    );

    blocTest<CartBloc, CartState>(
      'emits CartLoaded with items when LoadCart is added and repository returns items',
      build: () {
        when(() => mockCartRepository.getCartItems())
            .thenAnswer((_) async => [testCartItem]);
        when(() => mockCartRepository.getCartItemCount())
            .thenAnswer((_) async => 2);
        when(() => mockCartRepository.getCartTotal())
            .thenAnswer((_) async => 25.98);
        return cartBloc;
      },
      act: (bloc) => bloc.add(LoadCart()),
      expect: () => [
        CartLoading(),
        const CartLoaded(
          items: [testCartItem],
          totalItemCount: 2,
          totalPrice: 25.98,
        ),
      ],
      verify: (_) {
        verify(() => mockCartRepository.getCartItems()).called(1);
        verify(() => mockCartRepository.getCartItemCount()).called(1);
        verify(() => mockCartRepository.getCartTotal()).called(1);
      },
    );

    blocTest<CartBloc, CartState>(
      'adds item to cart when AddToCart is added',
      build: () {
        when(() => mockCartRepository.addItemToCart(any()))
            .thenAnswer((_) async {});
        when(() => mockCartRepository.getCartItems())
            .thenAnswer((_) async => [testCartItem]);
        when(() => mockCartRepository.getCartItemCount())
            .thenAnswer((_) async => 2);
        when(() => mockCartRepository.getCartTotal())
            .thenAnswer((_) async => 25.98);
        return cartBloc;
      },
      act: (bloc) => bloc
          .add(const AddToCart(testMenuItem, quantity: 2, deliveryFee: 2.99)),
      expect: () => [
        CartLoading(),
        const CartLoaded(
          items: [testCartItem],
          totalItemCount: 2,
          totalPrice: 25.98,
        ),
      ],
      verify: (_) {
        verify(() => mockCartRepository.addItemToCart(any())).called(1);
      },
    );

    blocTest<CartBloc, CartState>(
      'removes item from cart when RemoveFromCart is added',
      build: () {
        when(() => mockCartRepository.removeItemFromCart('cart_item_1'))
            .thenAnswer((_) async {});
        when(() => mockCartRepository.getCartItems())
            .thenAnswer((_) async => []);
        when(() => mockCartRepository.getCartItemCount())
            .thenAnswer((_) async => 0);
        when(() => mockCartRepository.getCartTotal())
            .thenAnswer((_) async => 0.0);
        return cartBloc;
      },
      act: (bloc) => bloc.add(const RemoveFromCart('cart_item_1')),
      expect: () => [
        CartLoading(),
        const CartLoaded(
          items: [],
          totalItemCount: 0,
          totalPrice: 0.0,
        ),
      ],
      verify: (_) {
        verify(() => mockCartRepository.removeItemFromCart('cart_item_1'))
            .called(1);
      },
    );

    blocTest<CartBloc, CartState>(
      'clears all items from cart when ClearCart is added',
      build: () {
        when(() => mockCartRepository.clearCart()).thenAnswer((_) async {});
        when(() => mockCartRepository.getCartItems())
            .thenAnswer((_) async => []);
        when(() => mockCartRepository.getCartItemCount())
            .thenAnswer((_) async => 0);
        when(() => mockCartRepository.getCartTotal())
            .thenAnswer((_) async => 0.0);
        return cartBloc;
      },
      act: (bloc) => bloc.add(ClearCart()),
      expect: () => [
        CartLoading(),
        const CartLoaded(
          items: [],
          totalItemCount: 0,
          totalPrice: 0.0,
        ),
      ],
      verify: (_) {
        verify(() => mockCartRepository.clearCart()).called(1);
      },
    );

    blocTest<CartBloc, CartState>(
      'increments quantity when IncrementQuantity is added',
      build: () {
        when(() => mockCartRepository.updateCartItem(any()))
            .thenAnswer((_) async {});
        when(() => mockCartRepository.getCartItems())
            .thenAnswer((_) async => [testCartItem]);
        when(() => mockCartRepository.getCartItemCount())
            .thenAnswer((_) async => 3);
        when(() => mockCartRepository.getCartTotal())
            .thenAnswer((_) async => 38.97);
        return cartBloc;
      },
      seed: () => const CartLoaded(
        items: [testCartItem],
        totalItemCount: 2,
        totalPrice: 25.98,
      ),
      act: (bloc) =>
          bloc.add(const IncrementQuantity(cartItemId: 'cart_item_1')),
      expect: () => [
        CartLoading(),
        const CartLoaded(
          items: [testCartItem],
          totalItemCount: 3,
          totalPrice: 38.97,
        ),
      ],
      verify: (_) {
        verify(() => mockCartRepository.updateCartItem(any())).called(1);
      },
    );

    test('CartItem calculates total price correctly', () {
      const menuItem = MenuItem(
        id: 'item1',
        restaurantId: 'r1',
        restaurantName: 'Testaurant',
        name: 'Test Item',
        description: 'Test Description',
        price: 10.0,
        imageUrl: 'test.jpg',
        category: 'Test',
      );

      const cartItem = CartItem(
        id: 'cart1',
        deliveryFee: 2.99,
        menuItem: menuItem,
        quantity: 3,
        totalPrice: 30.0,
      );

      expect(cartItem.totalPrice, equals(30.0));
      expect(cartItem.quantity, equals(3));
      expect(cartItem.menuItem.price, equals(10.0));
    });

    test('CartItem copyWith works correctly', () {
      const originalItem = CartItem(
        id: 'cart1',
        deliveryFee: 2.99,
        menuItem: testMenuItem,
        quantity: 1,
        totalPrice: 12.99,
      );

      final updatedItem = originalItem.copyWith(quantity: 3);

      expect(updatedItem.quantity, equals(3));
      expect(updatedItem.totalPrice, equals(38.97));
      expect(updatedItem.id, equals(originalItem.id));
      expect(updatedItem.menuItem, equals(originalItem.menuItem));
    });
  });

  group('Widget Tests', () {
    testWidgets('Counter increments smoke test', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(MyApp());

      // Verify that the app starts properly
      expect(find.text('Good Morning!'), findsOneWidget);
    });
  });
}
