# Aesthetic Shop - Flutter Shopping Cart App

A complete Flutter shopping cart application built with modern architecture and best practices. This project demonstrates clean architecture, Riverpod state management, GoRouter navigation, and Hive local storage.

## 🎯 Project Overview

**Aesthetic Shop** is a full-featured e-commerce shopping cart application with:

- ✅ Product listing with filtering and search capabilities
- ✅ Product detail screens with rich information
- ✅ Shopping cart management with quantity controls
- ✅ Discount/coupon code support
- ✅ Checkout process with form validation
- ✅ Persistent cart using Hive local storage
- ✅ Order confirmation screens
- ✅ Responsive design with smooth animations
- ✅ Clean architecture with separation of concerns
- ✅ Comprehensive error handling

## 🏗️ Architecture

The project follows **Clean Architecture** with three main layers:

### 1. **Presentation Layer**
   - **Screens**: UI pages (Home, Product Detail, Cart, Checkout, Order Success)
   - **Widgets**: Reusable UI components
   - Handles user interactions and displays data

### 2. **Domain Layer**
   - **Entities**: Pure business logic objects
   - **Repositories**: Abstract repository interfaces
   - Independent of any framework or external dependency

### 3. **Data Layer**
   - **Models**: JSON-serializable data models
   - **Data Sources**: Local data providers (JSON files, Hive)
   - **Repositories**: Concrete implementations
   - Manages data persistence and retrieval

## 📁 Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── app_constants.dart          # App-wide constants
│   ├── theme/
│   │   └── app_theme.dart              # Theme configuration
│   └── providers.dart                  # Riverpod providers
├── data/
│   ├── datasources/
│   │   ├── product_local_data_source.dart
│   │   └── cart_local_data_source.dart
│   ├── models/
│   │   ├── product_model.dart
│   │   └── hive_adapters.dart
│   └── repositories/
│       ├── product_repository_impl.dart
│       └── cart_repository_impl.dart
├── domain/
│   ├── entities/
│   │   ├── product.dart
│   │   ├── cart_item.dart
│   │   ├── cart.dart
│   │   └── order.dart
│   └── repositories/
│       ├── product_repository.dart
│       └── cart_repository.dart
├── presentation/
│   ├── screens/
│   │   ├── splash_screen.dart
│   │   ├── home_screen.dart
│   │   ├── product_detail_screen.dart
│   │   ├── cart_screen.dart
│   │   ├── checkout_screen.dart
│   │   └── order_success_screen.dart
│   └── widgets/
│       ├── product_card.dart
│       ├── cart_item_card.dart
│       └── order_summary.dart
├── routes/
│   └── app_router.dart                 # GoRouter configuration
└── main.dart                           # App entry point

assets/
├── data/
│   └── products.json                   # Product data
└── images/                             # Product images
```

## 🔧 Technologies & Dependencies

### Core Dependencies
- **flutter_riverpod**: State management
- **go_router**: Navigation and routing
- **hive_flutter**: Local data persistence
- **json_serializable**: JSON serialization
- **animations**: Animation effects

### Dev Dependencies
- **build_runner**: Code generation
- **riverpod_generator**: Riverpod code generation
- **mocktail**: Testing utilities

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.8+)
- Dart SDK
- Git

### Installation

1. **Clone the repository**
   ```bash
   cd c:\Users\flutter_projects\aesthetic_booking
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code**
   ```bash
   flutter pub run build_runner build
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 📱 Features

### 1. **Splash Screen**
   - Animated app logo and name
   - Auto-navigation to home after 3 seconds
   - Professional loading indicator

### 2. **Product Listing**
   - Grid view of products
   - Product cards with images, ratings, and prices
   - Discount percentage display
   - Quick "Add to Cart" button
   - Cart badge showing item count

### 3. **Product Details**
   - Full product information
   - High-quality image display
   - Category, rating, and review count
   - Stock availability status
   - Detailed description
   - Add to cart with validation

### 4. **Shopping Cart**
   - List of added items
   - Quantity increment/decrement controls
   - Remove item functionality
   - Coupon code application
   - Order summary with tax calculation
   - Empty cart state with navigation

### 5. **Checkout**
   - Customer information form
   - Email and phone validation
   - Address collection
   - Terms & conditions acceptance
   - Order processing
   - Loading state management

### 6. **Order Confirmation**
   - Success animation
   - Order confirmation message
   - "Continue Shopping" button

## 🎮 State Management with Riverpod

### Key Providers

**Product Providers:**
```dart
final productsProvider              // Get all products
final productByIdProvider           // Get single product
final productsByCategoryProvider    // Filter by category
```

**Cart Providers:**
```dart
final cartProvider                  // Main cart state
final cartItemCountProvider         // Total items count
final cartTotalQuantityProvider     // Total quantity
final cartTotalProvider             // Total price
final cartGrandTotalProvider        // Total with tax
final couponDiscountProvider        // Discount amount
```

**Data Sources:**
```dart
final productLocalDataSourceProvider
final cartLocalDataSourceProvider
```

**Repositories:**
```dart
final productRepositoryProvider
final cartRepositoryProvider
```

## 💾 Data Persistence

### Hive Local Storage
- Products and cart items are stored in Hive database
- Type-safe adapters for Product and CartItem entities
- Automatic persistence on every cart operation
- Cart data survives app restart

### JSON Assets
- `assets/data/products.json` contains initial product data
- Structured with all necessary fields for product display
- Easy to update and manage

## 🔐 Cart Operations

### Add to Cart
```dart
await cartNotifier.addToCart(product);
```

### Update Quantity
```dart
await cartNotifier.incrementQuantity(productId);
await cartNotifier.decrementQuantity(productId);
```

### Remove Item
```dart
await cartNotifier.removeFromCart(productId);
```

### Apply Coupon
```dart
await cartNotifier.applyCoupon('SAVE10', 10.0);
```

### Clear Cart
```dart
await cartNotifier.clearCart();
```

## 🎨 Theme & Styling

- **Color Scheme**: Material Design 3 colors
- **Primary Color**: Deep Purple (#6200EE)
- **Secondary Color**: Teal (#03DAC6)
- **Consistent spacing** using standardized padding values
- **Rounded corners** for modern appearance
- **Dark theme** support included

## ✅ Coupon Codes

Pre-configured test coupon codes:
- `SAVE10` - 10% discount
- `SAVE20` - 20% discount
- `SUMMER` - 15% discount

## 🧪 Error Handling

- Graceful handling of missing products
- JSON parsing error management
- Form validation on checkout
- Stock availability validation
- Network error simulation support

## 📊 Pricing Calculation

```
Subtotal = Sum of (price × quantity) for all items
Tax = Subtotal × 10%
Discount = Subtotal × (discount_percentage / 100)
Total = Subtotal - Discount
Grand Total = Total + Tax
```

## 🎬 Navigation Flow

```
Splash Screen (3s)
    ↓
Home Screen (Product Listing)
    ├→ Product Detail Screen
    │   └→ Add to Cart
    ├→ Cart Screen (View/Edit Cart)
    │   └→ Checkout Screen
    │       └→ Order Success Screen
    │           └→ Back to Home
    └→ Continue Shopping
```

## 📝 Code Quality

- **Clean Code**: Follows Dart style guide
- **Comments**: Well-documented complex logic
- **Error Handling**: Try-catch blocks with meaningful messages
- **Type Safety**: Strong typing throughout
- **Naming Conventions**: Clear, descriptive variable names
- **Modular Design**: Reusable components

## 🚀 Performance Optimizations

- Lazy loading of products
- Efficient grid rendering with `GridView.builder`
- State caching with Riverpod
- Optimized image loading with error handlers
- Minimal rebuilds with proper provider watching

## 📱 Responsive Design

- Adapts to different screen sizes
- Proper padding and spacing
- Mobile-first design approach
- Touch-friendly button sizes (min 48dp)

## 🐛 Known Limitations

1. Images are placeholder text files (replace with actual images)
2. No real backend API (uses JSON assets)
3. No payment gateway integration
4. No order history persistence
5. Coupon codes are hardcoded

## 🔮 Future Enhancements

- [ ] Product search functionality
- [ ] Product filtering by category
- [ ] User authentication
- [ ] Order history and tracking
- [ ] Wishlist feature
- [ ] Product reviews and ratings
- [ ] Push notifications
- [ ] Real payment gateway integration
- [ ] Multi-language support
- [ ] Comprehensive unit tests
- [ ] Widget tests for UI components
