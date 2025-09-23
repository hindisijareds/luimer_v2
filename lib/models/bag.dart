class Bag {
  final String id;
  final String name;
  final String brand;
  final double price;
  final String description;
  final String imageUrl;
  final List<String> colors;
  final String material;
  final Map<String, dynamic> dimensions;
  final bool inStock;

  Bag({
    required this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.description,
    required this.imageUrl,
    required this.colors,
    required this.material,
    required this.dimensions,
    this.inStock = true,
  });

  factory Bag.fromJson(Map<String, dynamic> json) {
    return Bag(
      id: json['id'] as String,
      name: json['name'] as String,
      brand: json['brand'] as String,
      price: json['price'].toDouble(),
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      colors: List<String>.from(json['colors']),
      material: json['material'] as String,
      dimensions: json['dimensions'] as Map<String, dynamic>,
      inStock: json['inStock'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'price': price,
      'description': description,
      'imageUrl': imageUrl,
      'colors': colors,
      'material': material,
      'dimensions': dimensions,
      'inStock': inStock,
    };
  }
} 