import 'product.dart';

/// Domain entity for Cart Item
class CartItem {
  final String id;
  final Product product;
  int quantity;

  CartItem({required this.id, required this.product, required this.quantity});

  /// Calculate total price for this cart item
  double get totalPrice => product.price * quantity;

  /// Create a copy with modified fields
  CartItem copyWith({String? id, Product? product, int? quantity}) {
    return CartItem(
      id: id ?? this.id,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }
}
