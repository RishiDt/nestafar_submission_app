import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'presentation/blocs/observer.dart';
import 'presentation/blocs/restaurant/restaurant_bloc.dart';
import 'presentation/blocs/cart/cart_bloc.dart';
import 'presentation/blocs/order/order_bloc.dart';
import 'presentation/blocs/restaurant/restaurant_event.dart';
import 'presentation/pages/home_page.dart';
import 'data/repositories/restaurant_repository_impl.dart';
import 'data/repositories/cart_repository_impl.dart';
import 'data/repositories/order_repository_impl.dart';
import 'data/datasources/dummy_data_source.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Bloc.observer = MyBlocObserver();

    // Initialize data source and repositories
    final dummyDataSource = DummyDataSource();
    final restaurantRepository = RestaurantRepositoryImpl(dummyDataSource);
    final cartRepository = CartRepositoryImpl();
    final orderRepository = OrderRepositoryImpl();

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              RestaurantBloc(restaurantRepository)..add(LoadRestaurants()),
        ),
        BlocProvider(
          create: (context) => CartBloc(cartRepository),
        ),
        BlocProvider(
          create: (context) => OrderBloc(orderRepository),
        ),
      ],
      child: MaterialApp(
        title: 'Food Ordering App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.orange,
          primaryColor: const Color(0xFFFF6B35),
          scaffoldBackgroundColor: const Color(0xFFFAFAFA),
          textTheme: GoogleFonts.poppinsTextTheme(),
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.white,
            elevation: 0,
            iconTheme: const IconThemeData(color: Colors.black),
            titleTextStyle: GoogleFonts.poppins(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B35),
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        home: HomePage(),
      ),
    );
  }
}
