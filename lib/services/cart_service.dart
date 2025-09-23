import 'package:flutter/foundation.dart';
import 'package:luxury_bags_new_2/models/bag.dart';
import 'package:luxury_bags_new_2/models/cart_item.dart';

class CartService extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);
  
  double get totalPrice => _items.fold(0, (sum, item) => sum + item.totalPrice);
  
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  bool hasItem(Bag bag) {
    return _items.any((item) => item.bag.id == bag.id);
  }

  CartItem? getItem(Bag bag) {
    try {
      return _items.firstWhere((item) => item.bag.id == bag.id);
    } catch (e) {
      return null;
    }
  }

  void addItem(Bag bag, {int quantity = 1}) {
    final existingItem = getItem(bag);
    if (existingItem != null) {
      existingItem.quantity += quantity;
    } else {
      _items.add(CartItem(bag: bag, quantity: quantity));
    }
    notifyListeners();
  }

  void updateQuantity(Bag bag, int quantity) {
    final item = getItem(bag);
    if (item != null) {
      if (quantity > 0) {
        item.quantity = quantity;
      } else {
        _items.remove(item);
      }
      notifyListeners();
    }
  }

  void removeItem(Bag bag) {
    _items.removeWhere((item) => item.bag.id == bag.id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
} 