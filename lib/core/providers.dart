import 'package:aesthetic_booking/domain/entities/cart_item.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/datasources/cart_local_data_source.dart';
import '../data/datasources/product_local_data_source.dart';
import '../data/repositories/cart_repository_impl.dart';
import '../data/repositories/product_repository_impl.dart';
import '../domain/entities/cart.dart';
import '../domain/entities/product.dart';

// ============ Data Sources ============

/// Product local data source provider
final productLocalDataSourceProvider = Provider<ProductLocalDataSource>((ref) {
  return ProductLocalDataSourceImpl();
});

/// Cart local data source provider
final cartLocalDataSourceProvider = Provider<CartLocalDataSource>((ref) {
  return CartLocalDataSourceImpl();
});

// ============ Repositories ============

/// Product repository provider
final productRepositoryProvider = Provider<ProductRepositoryImpl>((ref) {
  final localDataSource = ref.watch(productLocalDataSourceProvider);
  return ProductRepositoryImpl(localDataSource: localDataSource);
});

/// Cart repository provider
final cartRepositoryProvider = Provider<CartRepositoryImpl>((ref) {
  final localDataSource = ref.watch(cartLocalDataSourceProvider);
  return CartRepositoryImpl(localDataSource: localDataSource);
});

// ============ Products ============

/// Fetch all products
final productsProvider = FutureProvider<List<Product>>((ref) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.getProducts();
});

/// Get product by ID
final productByIdProvider = FutureProvider.family<Product?, String>((
  ref,
  id,
) async {
  final repository = ref.watch(productRepositoryProvider);
  return repository.getProductById(id);
});

/// Get products by category
final productsByCategoryProvider = FutureProvider.family<List<Product>, String>(
  (ref, category) async {
    final products = await ref.watch(productsProvider.future);
    return products
        .where(
          (product) => product.category.toLowerCase() == category.toLowerCase(),
        )
        .toList();
  },
);

// ============ Cart ============

/// Cart state provider
final cartProvider = StateNotifierProvider<CartNotifier, Cart>((ref) {
  final repository = ref.watch(cartRepositoryProvider);
  return CartNotifier(repository: repository);
});

/// Cart item count provider
final cartItemCountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.itemCount;
});

/// Cart total quantity provider
final cartTotalQuantityProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.totalQuantity;
});

/// Cart total provider
final cartTotalProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.total;
});

/// Cart grand total provider (with tax)
final cartGrandTotalProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.grandTotal;
});

// ============ Discount ============

/// Coupon discount provider
final couponDiscountProvider = StateProvider<double>((ref) {
  return 0.0;
});

// ============ Cart Notifier ============

/// StateNotifier for managing cart state
class CartNotifier extends StateNotifier<Cart> {
  final CartRepositoryImpl repository;

  CartNotifier({required this.repository})
    : super(Cart(items: [], discountPercentage: 0.0)) {
    _initCart();
  }

  /// Initialize cart from persistent storage
  Future<void> _initCart() async {
    final savedCart = await repository.getCart();
    state = savedCart;
  }

  /// Add item to cart
  Future<void> addToCart(Product product) async {
    final existingItem = state.items.firstWhere(
      (item) => item.product.id == product.id,
      orElse: () => CartItem(id: product.id, product: product, quantity: 0),
    );

    if (existingItem.quantity > 0) {
      // Item already exists, increment quantity
      incrementQuantity(product.id);
    } else {
      // Add new item
      final newItem = CartItem(id: product.id, product: product, quantity: 1);
      final updatedItems = [...state.items, newItem];
      final updatedCart = state.copyWith(items: updatedItems);
      state = updatedCart;
      await repository.saveCart(updatedCart);
    }
  }

  /// Remove item from cart
  Future<void> removeFromCart(String productId) async {
    final updatedItems = state.items
        .where((item) => item.product.id != productId)
        .toList();
    final updatedCart = state.copyWith(items: updatedItems);
    state = updatedCart;
    await repository.saveCart(updatedCart);
  }

  /// Increment item quantity
  Future<void> incrementQuantity(String productId) async {
    final updatedItems = state.items.map((item) {
      if (item.product.id == productId) {
        return item.copyWith(quantity: item.quantity + 1);
      }
      return item;
    }).toList();
    final updatedCart = state.copyWith(items: updatedItems);
    state = updatedCart;
    await repository.saveCart(updatedCart);
  }

  /// Decrement item quantity
  Future<void> decrementQuantity(String productId) async {
    final updatedItems = state.items
        .map((item) {
          if (item.product.id == productId && item.quantity > 1) {
            return item.copyWith(quantity: item.quantity - 1);
          }
          return item;
        })
        .where((item) => item.quantity > 0)
        .toList();
    final updatedCart = state.copyWith(items: updatedItems);
    state = updatedCart;
    await repository.saveCart(updatedCart);
  }

  /// Apply discount code
  Future<void> applyCoupon(String couponCode, double discountPercentage) async {
    final updatedCart = state.copyWith(
      discountPercentage: discountPercentage,
      couponCode: couponCode,
    );
    state = updatedCart;
    await repository.saveCart(updatedCart);
  }

  /// Clear all items
  Future<void> clearCart() async {
    final updatedCart = Cart(items: [], discountPercentage: 0.0);
    state = updatedCart;
    await repository.clearCart();
  }
}
