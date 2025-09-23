import 'package:luxury_bags_new_2/models/bag.dart';

class CartItem {
  final Bag bag;
  int quantity;

  CartItem({
    required this.bag,
    this.quantity = 1,
  });

  double get totalPrice => bag.price * quantity;
} 