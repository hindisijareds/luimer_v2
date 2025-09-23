import 'package:luxury_bags_new_2/models/bag.dart';

class BagService {
  static final List<Bag> bags = [
    Bag(
      id: '1',
      name: 'Monogram Denim Bag',
      brand: 'Louis Vuitton',
      price: 2150.00,
      description: 'Classic monogram denim handbag with leather trim and gold hardware. Perfect for everyday use with its spacious interior and iconic design.',
      imageUrl: 'assets/images/monogram_denim_bag.jpg',
      colors: ['Blue', 'Navy'],
      material: 'Denim, Leather',
      dimensions: {'length': 35, 'height': 24, 'width': 13},
    ),
    Bag(
      id: '2',
      name: 'Multicolor Canvas Bag',
      brand: 'Louis Vuitton',
      price: 3200.00,
      description: 'Stunning multicolor canvas bag featuring vibrant LV monogram print. A statement piece that combines style with functionality.',
      imageUrl: 'assets/images/multicolor_canvas_bag.jpg',
      colors: ['White', 'Multicolor'],
      material: 'Canvas, Leather',
      dimensions: {'length': 32, 'height': 22, 'width': 11},
    ),
    Bag(
      id: '3',
      name: 'Burgundy Leather Tote',
      brand: 'Miyaco',
      price: 1250.00,
      description: 'Elegant burgundy leather tote with minimalist design. Features a spacious interior and premium leather construction.',
      imageUrl: 'assets/images/burgandy_leather_tote.jpg',
      colors: ['Burgundy'],
      material: 'Premium Leather',
      dimensions: {'length': 38, 'height': 28, 'width': 15},
    ),
    Bag(
      id: '4',
      name: 'Goyard St. Louis Tote',
      brand: 'Goyard',
      price: 2800.00,
      description: 'Iconic Goyard tote featuring the classic chevron pattern. Lightweight and perfect for travel or daily use.',
      imageUrl: 'assets/images/goyard_louise_tote.jpg',
      colors: ['Black', 'Tan'],
      material: 'Coated Canvas, Leather',
      dimensions: {'length': 45, 'height': 30, 'width': 15},
    ),
    Bag(
      id: '5',
      name: 'Studded Mini Backpack',
      brand: 'Vbiger',
      price: 890.00,
      description: 'Chic black leather backpack with gold stud details. Perfect size for everyday essentials with a touch of edge.',
      imageUrl: 'assets/images/studden_mini_backpack.jpg',
      colors: ['Black'],
      material: 'Leather',
      dimensions: {'length': 25, 'height': 30, 'width': 12},
    ),
    Bag(
      id: '6',
      name: 'Taupe Mini Handle Bag',
      brand: 'Isabel Bernard',
      price: 980.00,
      description: 'Sophisticated taupe leather bag with gold chain detail. Perfect for both casual and formal occasions.',
      imageUrl: 'assets/images/mini_handle_bag.jpg',
      colors: ['Taupe'],
      material: 'Premium Leather',
      dimensions: {'length': 20, 'height': 15, 'width': 8},
    ),
    Bag(
      id: '7',
      name: 'Pink Camera Bag',
      brand: 'Aigner',
      price: 750.00,
      description: 'Cute and compact pink leather camera bag. Features multiple compartments and an adjustable strap.',
      imageUrl: 'assets/images/pink_camera_bag.jpg',
      colors: ['Pink'],
      material: 'Leather',
      dimensions: {'length': 22, 'height': 16, 'width': 7},
    ),
    Bag(
      id: '8',
      name: 'Classic Black Tote',
      brand: 'Michael Kors',
      price: 1100.00,
      description: 'Timeless black leather tote with signature hardware. Perfect for work and everyday use.',
      imageUrl: 'assets/images/classic_black_tote.jpg',
      colors: ['Black'],
      material: 'Saffiano Leather',
      dimensions: {'length': 40, 'height': 28, 'width': 16},
    ),
    Bag(
      id: '9',
      name: 'Natural Straw Tote',
      brand: 'Summer Collection',
      price: 680.00,
      description: 'Handwoven straw tote with leather handles. Perfect for beach days and summer outings.',
      imageUrl: 'assets/images/natural_straw_tote.jpg',
      colors: ['Natural'],
      material: 'Straw, Leather',
      dimensions: {'length': 42, 'height': 32, 'width': 15},
    ),
  ];

  // Get all bags
  List<Bag> getAllBags() {
    return bags;
  }

  // Get bag by ID
  Bag? getBagById(String id) {
    try {
      return bags.firstWhere((bag) => bag.id == id);
    } catch (e) {
      return null;
    }
  }

  // Get bags by category
  List<Bag> getBagsByCategory(String category) {
    switch (category.toLowerCase()) {
      case 'tote bags':
        return bags.where((bag) => bag.name.toLowerCase().contains('tote')).toList();
      case 'backpacks':
        return bags.where((bag) => bag.name.toLowerCase().contains('backpack')).toList();
      case 'crossbody':
        return bags.where((bag) => bag.name.toLowerCase().contains('camera') || bag.name.toLowerCase().contains('crossbody')).toList();
      case 'limited edition':
        return bags.where((bag) => bag.price > 2000).toList();
      default:
        return bags;
    }
  }

  // Search bags
  List<Bag> searchBags(String query) {
    query = query.toLowerCase();
    return bags.where((bag) =>
        bag.name.toLowerCase().contains(query) ||
        bag.brand.toLowerCase().contains(query) ||
        bag.description.toLowerCase().contains(query)).toList();
  }
} 