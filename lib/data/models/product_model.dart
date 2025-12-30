import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/product.dart';

part 'product_model.g.dart';

/// Data model for Product with JSON serialization
@JsonSerializable()
class ProductModel {
  final String id;
  final String name;
  final String description;
  final double price;
  @JsonKey(name: 'original_price')
  final double? originalPrice;
  @JsonKey(name: 'image_url')
  final String imageUrl;
  final String category;
  final double rating;
  @JsonKey(name: 'review_count')
  final int reviewCount;
  final int stock;

  ProductModel({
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

  /// Convert from JSON
  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  /// Convert to JSON
  Map<String, dynamic> toJson() => _$ProductModelToJson(this);

  /// Convert to domain entity
  Product toDomain() => Product(
    id: id,
    name: name,
    description: description,
    price: price,
    originalPrice: originalPrice,
    imageUrl: imageUrl,
    category: category,
    rating: rating,
    reviewCount: reviewCount,
    stock: stock,
  );
}
