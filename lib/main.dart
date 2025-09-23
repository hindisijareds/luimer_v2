import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:luxury_bags_new_2/services/cart_service.dart';
import 'package:luxury_bags_new_2/services/wishlist_service.dart';
import 'package:luxury_bags_new_2/screens/home_screen.dart';
import 'package:luxury_bags_new_2/screens/cart_screen.dart';
import 'package:luxury_bags_new_2/screens/wishlist_screen.dart';
import 'package:luxury_bags_new_2/screens/checkout_screen.dart';
import 'package:luxury_bags_new_2/utils/theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartService()),
        ChangeNotifierProvider(create: (_) => WishlistService()),
      ],
      child: MaterialApp(
        title: 'Luxury Bags',
        theme: AppTheme.theme,
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => const HomeScreen(),
          '/cart': (context) => const CartScreen(),
          '/wishlist': (context) => const WishlistScreen(),
          '/checkout': (context) => const CheckoutScreen(),
        },
      ),
    );
  }
}
