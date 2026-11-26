/// Simple immutable product model.
class Product {
  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.rating,
    required this.price,
  });

  /// Unique product key (plain data, not a Flutter widget Key).
  final String id;
  final String title;
  final String description;
  final double rating;
  final double price;
}