import '../../domain/entities/cart.dart';
import '../datasources/cart_local_data_source.dart';

/// Abstract repository for cart
abstract class CartRepository {
  Future<Cart> getCart();
  Future<void> saveCart(Cart cart);
  Future<void> clearCart();
}

/// Implementation of CartRepository
class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource _localDataSource;

  CartRepositoryImpl({required CartLocalDataSource localDataSource})
    : _localDataSource = localDataSource;

  /// Get cart
  @override
  Future<Cart> getCart() async {
    return await _localDataSource.getCart();
  }

  /// Save cart
  @override
  Future<void> saveCart(Cart cart) async {
    return await _localDataSource.saveCart(cart);
  }

  /// Clear cart
  @override
  Future<void> clearCart() async {
    return await _localDataSource.clearCart();
  }
}
