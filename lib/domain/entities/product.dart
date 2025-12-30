/// Domain entity for Product
class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? originalPrice;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviewCount;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.imageUrl,
    required this.category,
    required this.rating,
    required this.reviewCount,
    required this.stock,
  });

  // Calculate discount percentage if original price exists
  double? get discountPercentage {
    if (originalPrice == null) return null;
    return ((originalPrice! - price) / originalPrice! * 100).roundToDouble();
  }

  // Check if product is in stock
  bool get isInStock => stock > 0;
}
