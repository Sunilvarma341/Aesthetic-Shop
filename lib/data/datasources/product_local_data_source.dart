import 'package:flutter/services.dart';
import 'dart:convert';
import '../models/product_model.dart';

/// Abstract local data source for products
abstract class ProductLocalDataSource {
  Future<List<ProductModel>> getProducts();
}

/// Implementation of ProductLocalDataSource
class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  /// Load products from JSON assets
  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      final jsonString = await rootBundle.loadString(
        'assets/data/products.json',
      );
      final jsonResponse = json.decode(jsonString) as List;
      return jsonResponse
          .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }
}
