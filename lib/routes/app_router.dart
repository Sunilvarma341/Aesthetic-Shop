import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/constants/app_constants.dart';
import '../presentation/screens/splash_screen.dart';
import '../presentation/screens/spa_home_screen.dart';
import '../presentation/screens/main_shell.dart';
import '../presentation/screens/store_profile_screen.dart';
import '../presentation/screens/service_booking_screen.dart';
import '../presentation/screens/location_prompt_screen.dart';
import '../presentation/screens/product_detail_screen.dart';
import '../presentation/screens/cart_screen.dart';
import '../presentation/screens/checkout_screen.dart';
import '../presentation/screens/order_success_screen.dart';

/// GoRouter configuration
final goRouterProvider = GoRouter(
  routes: [
    /// Splash screen route
    GoRoute(
      path: AppConstants.splash,
      builder: (context, state) => const SplashScreen(),
    ),

    /// Home (app shell with bottom nav)
    GoRoute(
      path: AppConstants.home,
      builder: (context, state) => const MainShell(),
    ),

    /// Spa home route (alternate)
    GoRoute(
      path: AppConstants.spaHome,
      builder: (context, state) => const SpaHomeScreen(),
    ),

    /// Location prompt (first-run)
    GoRoute(
      path: AppConstants.locationPrompt,
      builder: (context, state) => const LocationPromptScreen(),
    ),

    /// Store profile route
    GoRoute(
      path: '${AppConstants.storeProfile}/:id',
      builder: (context, state) {
        final storeId = state.pathParameters['id'] ?? '';
        return StoreProfileScreen(storeId: storeId);
      },
    ),

    /// Service booking route
    GoRoute(
      path: AppConstants.serviceBooking,
      builder: (context, state) => const ServiceBookingScreen(),
    ),

    /// Product detail screen route
    GoRoute(
      path: '${AppConstants.productDetail}/:id',
      builder: (context, state) {
        final productId = state.pathParameters['id'] ?? '';
        return ProductDetailScreen(productId: productId);
      },
    ),

    /// Cart screen route
    GoRoute(
      path: AppConstants.cart,
      builder: (context, state) => const CartScreen(),
    ),

    /// Checkout screen route
    GoRoute(
      path: AppConstants.checkout,
      builder: (context, state) => const CheckoutScreen(),
    ),

    /// Order success screen route
    GoRoute(
      path: AppConstants.orderSuccess,
      builder: (context, state) => const OrderSuccessScreen(),
    ),
  ],

  /// Error handler
  errorBuilder: (context, state) {
    return Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(child: Text('Page not found: ${state.uri}')),
    );
  },

  /// Redirect logic for splash screen
  redirect: (context, state) {
    final isGoingToSplash = state.matchedLocation == AppConstants.splash;
    if (isGoingToSplash) {
      return null;
    }
    return null;
  },
);
