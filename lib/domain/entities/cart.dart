import 'cart_item.dart';

/// Domain entity for Cart
class Cart {
  final List<CartItem> items;
  final double discountPercentage;
  final String? couponCode;

  Cart({required this.items, this.discountPercentage = 0.0, this.couponCode});

  /// Get subtotal (sum of all item prices)
  double get subtotal => items.fold(0, (sum, item) => sum + item.totalPrice);

  /// Get discount amount
  double get discountAmount => subtotal * (discountPercentage / 100);

  /// Get total after discount
  double get total => subtotal - discountAmount;

  /// Get tax (10% of subtotal)
  double get tax => subtotal * 0.10;

  /// Get grand total with tax
  double get grandTotal => total + tax;

  /// Get item count
  int get itemCount => items.length;

  /// Get total quantity
  int get totalQuantity => items.fold(0, (sum, item) => sum + item.quantity);

  /// Check if cart is empty
  bool get isEmpty => items.isEmpty;

  /// Create a copy with modified fields
  Cart copyWith({
    List<CartItem>? items,
    double? discountPercentage,
    String? couponCode,
  }) {
    return Cart(
      items: items ?? this.items,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      couponCode: couponCode ?? this.couponCode,
    );
  }
}
