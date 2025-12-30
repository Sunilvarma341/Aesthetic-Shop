import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/providers.dart';
import '../widgets/cart_item_card.dart';
import '../widgets/order_summary.dart';

/// Shopping cart screen
class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  final TextEditingController _couponController = TextEditingController();
  bool _showCouponField = false;

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartProvider);
    final couponDiscount = ref.watch(couponDiscountProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping Cart'),
        actions: [
          if (cart.items.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: () {
                _showClearCartDialog(context, ref);
              },
            ),
        ],
      ),
      body: cart.isEmpty
          ? _buildEmptyCart(context)
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(AppTheme.spacingMedium),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Cart items
                    Text(
                      'Items (${cart.itemCount})',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: AppTheme.spacingMedium),

                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: cart.items.length,
                      itemBuilder: (context, index) {
                        final item = cart.items[index];
                        return CartItemCard(
                          item: item,
                          onRemove: () {
                            ref
                                .read(cartProvider.notifier)
                                .removeFromCart(item.product.id);
                          },
                          onIncrement: () {
                            ref
                                .read(cartProvider.notifier)
                                .incrementQuantity(item.product.id);
                          },
                          onDecrement: () {
                            ref
                                .read(cartProvider.notifier)
                                .decrementQuantity(item.product.id);
                          },
                        );
                      },
                    ),
                    const SizedBox(height: AppTheme.spacingLarge),

                    // Coupon section
                    _buildCouponSection(context, ref),
                    const SizedBox(height: AppTheme.spacingLarge),

                    // Order summary
                    OrderSummary(
                      subtotal: cart.subtotal,
                      tax: cart.tax,
                      discount: couponDiscount > 0
                          ? cart.subtotal * (couponDiscount / 100)
                          : 0,
                      total: cart.total,
                      couponCode: cart.couponCode,
                    ),
                  ],
                ),
              ),
            ),
      bottomNavigationBar: cart.isEmpty
          ? null
          : Padding(
              padding: const EdgeInsets.all(AppTheme.spacingMedium),
              child: SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    context.go(AppConstants.checkout);
                  },
                  child: const Text('Proceed to Checkout'),
                ),
              ),
            ),
    );
  }

  /// Build empty cart widget
  Widget _buildEmptyCart(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 80,
            color: AppTheme.textHintColor,
          ),
          const SizedBox(height: AppTheme.spacingLarge),
          Text(
            'Your Cart is Empty',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: AppTheme.spacingSmall),
          Text(
            'Add some items to get started',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppTheme.spacingLarge),
          ElevatedButton(
            onPressed: () {
              context.go(AppConstants.home);
            },
            child: const Text('Continue Shopping'),
          ),
        ],
      ),
    );
  }

  /// Build coupon section
  Widget _buildCouponSection(BuildContext context, WidgetRef ref) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Have a Coupon?',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _showCouponField = !_showCouponField;
                    });
                  },
                  child: Text(_showCouponField ? 'Hide' : 'Show'),
                ),
              ],
            ),
            if (_showCouponField) ...[
              const SizedBox(height: AppTheme.spacingMedium),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _couponController,
                      decoration: InputDecoration(
                        hintText: 'Enter coupon code',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            AppTheme.radiusSmall,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacingSmall),
                  ElevatedButton(
                    onPressed: () {
                      _applyCoupon(context, ref);
                    },
                    child: const Text('Apply'),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Apply coupon code
  void _applyCoupon(BuildContext context, WidgetRef ref) {
    final code = _couponController.text.trim().toUpperCase();

    // Mock coupon codes
    const coupons = {'SAVE10': 10.0, 'SAVE20': 20.0, 'SUMMER': 15.0};

    if (coupons.containsKey(code)) {
      final discount = coupons[code]!;
      ref.read(couponDiscountProvider.notifier).state = discount;
      ref.read(cartProvider.notifier).applyCoupon(code, discount);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Coupon $code applied! $discount% discount')),
      );
      _couponController.clear();
      setState(() {
        _showCouponField = false;
      });
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Invalid coupon code')));
    }
  }

  /// Show clear cart confirmation dialog
  void _showClearCartDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Clear Cart'),
          content: const Text(
            'Are you sure you want to remove all items from your cart?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                ref.read(cartProvider.notifier).clearCart();
                Navigator.pop(context);
              },
              child: const Text(
                'Clear',
                style: TextStyle(color: AppTheme.errorColor),
              ),
            ),
          ],
        );
      },
    );
  }
}
