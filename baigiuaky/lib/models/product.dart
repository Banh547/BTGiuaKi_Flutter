// lib/models/product.dart
class Product {
  final int id;
  final String title;
  final double price;
  final String image;
  final String description;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.image,
    required this.description,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      price: (json['price'] as num).toDouble(),
      // với dummyjson: dùng thumbnail hoặc image
      image: json['thumbnail'] as String,
      description: json['description'] as String,
    );
  }
}
