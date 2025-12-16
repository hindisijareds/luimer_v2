import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:luxury_bags_new_2/services/cart_service.dart';
import 'package:luxury_bags_new_2/services/wishlist_service.dart';

import 'package:luxury_bags_new_2/screens/home_screen.dart';
import 'package:luxury_bags_new_2/screens/cart_screen.dart';
import 'package:luxury_bags_new_2/screens/wishlist_screen.dart';
import 'package:luxury_bags_new_2/screens/checkout_screen.dart';
import 'package:luxury_bags_new_2/utils/theme.dart';

// ✅ AUTH (inside lib/auth/)
import 'package:luxury_bags_new_2/auth/auth_service.dart';
import 'package:luxury_bags_new_2/auth/auth_gate.dart';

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

        // ✅ Provide AuthService globally
        ChangeNotifierProvider(create: (_) => AuthService()),
      ],
      child: MaterialApp(
        title: 'Luxury Bags',
        theme: AppTheme.theme,
        debugShowCheckedModeBanner: false,

        // ✅ AuthGate decides whether LoginPage or HomeScreen shows
        home: Builder(
          builder: (context) {
            final auth = Provider.of<AuthService>(context, listen: false);
            return AuthGate(
              auth: auth,
              home: const HomeScreen(),
            );
          },
        ),

        // ✅ Keep your existing routes (cart, wishlist, checkout)
        routes: {
          '/cart': (context) => const CartScreen(),
          '/wishlist': (context) => const WishlistScreen(),
          '/checkout': (context) => const CheckoutScreen(),
        },
      ),
    );
  }
}
