import 'cart.dart';

/// Domain entity for Order
class Order {
  final String id;
  final Cart cart;
  final String customerName;
  final String customerEmail;
  final String customerPhone;
  final String deliveryAddress;
  final DateTime orderDate;
  final OrderStatus status;

  Order({
    required this.id,
    required this.cart,
    required this.customerName,
    required this.customerEmail,
    required this.customerPhone,
    required this.deliveryAddress,
    required this.orderDate,
    required this.status,
  });

  /// Create a copy with modified fields
  Order copyWith({
    String? id,
    Cart? cart,
    String? customerName,
    String? customerEmail,
    String? customerPhone,
    String? deliveryAddress,
    DateTime? orderDate,
    OrderStatus? status,
  }) {
    return Order(
      id: id ?? this.id,
      cart: cart ?? this.cart,
      customerName: customerName ?? this.customerName,
      customerEmail: customerEmail ?? this.customerEmail,
      customerPhone: customerPhone ?? this.customerPhone,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      orderDate: orderDate ?? this.orderDate,
      status: status ?? this.status,
    );
  }
}

enum OrderStatus {
  pending('Pending'),
  confirmed('Confirmed'),
  shipped('Shipped'),
  delivered('Delivered'),
  cancelled('Cancelled');

  final String displayName;
  const OrderStatus(this.displayName);
}
