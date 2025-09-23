import 'package:flutter/foundation.dart';
import 'package:luxury_bags_new_2/models/bag.dart';

class WishlistService extends ChangeNotifier {
  final Set<String> _wishlistIds = {};

  bool isInWishlist(String bagId) => _wishlistIds.contains(bagId);

  void toggleWishlist(Bag bag) {
    if (_wishlistIds.contains(bag.id)) {
      _wishlistIds.remove(bag.id);
    } else {
      _wishlistIds.add(bag.id);
    }
    notifyListeners();
  }

  List<String> get wishlistIds => _wishlistIds.toList();
  
  int get wishlistCount => _wishlistIds.length;

  void clear() {
    _wishlistIds.clear();
    notifyListeners();
  }
} 