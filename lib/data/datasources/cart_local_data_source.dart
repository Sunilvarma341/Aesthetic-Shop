import 'package:hive/hive.dart';
import '../../domain/entities/cart.dart';
import '../../domain/entities/cart_item.dart';

/// Abstract local data source for cart
abstract class CartLocalDataSource {
  Future<Cart> getCart();
  Future<void> saveCart(Cart cart);
  Future<void> clearCart();
}

/// Implementation of CartLocalDataSource using Hive
class CartLocalDataSourceImpl implements CartLocalDataSource {
  static const String _cartBoxName = 'cart_box';

  /// Get cart from Hive storage
  @override
  Future<Cart> getCart() async {
    try {
      final box = await Hive.openBox<CartItem>(_cartBoxName);
      final items = box.values.toList();
      return Cart(items: items, discountPercentage: 0.0);
    } catch (e) {
      return Cart(items: [], discountPercentage: 0.0);
    }
  }

  /// Save cart to Hive storage
  @override
  Future<void> saveCart(Cart cart) async {
    try {
      final box = await Hive.openBox<CartItem>(_cartBoxName);
      await box.clear();
      for (int i = 0; i < cart.items.length; i++) {
        await box.putAt(i, cart.items[i]);
      }
    } catch (e) {
      throw Exception('Failed to save cart: $e');
    }
  }

  /// Clear cart from Hive storage
  @override
  Future<void> clearCart() async {
    try {
      final box = await Hive.openBox<CartItem>(_cartBoxName);
      await box.clear();
    } catch (e) {
      throw Exception('Failed to clear cart: $e');
    }
  }
}
