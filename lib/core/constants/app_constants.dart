/// App constants
class AppConstants {
  AppConstants._();

  // Routes
  static const String splash = '/';
  static const String home = '/home';
  static const String spaHome = '/spa-home';
  static const String storeProfile = '/store';
  static const String serviceBooking = '/booking';
  static const String locationPrompt = '/location';
  static const String productDetail = '/product';
  static const String cart = '/cart';
  static const String checkout = '/checkout';
  static const String orderSuccess = '/order-success';

  // Hive boxes
  static const String cartBoxName = 'cart_box';

  // Animation durations
  static const Duration shortDuration = Duration(milliseconds: 300);
  static const Duration mediumDuration = Duration(milliseconds: 500);
  static const Duration longDuration = Duration(milliseconds: 800);

  // Pagination
  static const int pageSize = 10;

  // Default values
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 12.0;
  static const double taxRate = 0.10; // 10% tax
}
