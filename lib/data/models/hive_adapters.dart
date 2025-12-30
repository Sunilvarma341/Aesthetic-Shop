import 'package:hive/hive.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/entities/product.dart';

/// Hive adapter for CartItem persistence
class CartItemAdapter extends TypeAdapter<CartItem> {
  @override
  final int typeId = 1;

  @override
  CartItem read(BinaryReader reader) {
    final product = reader.read() as Product;
    final quantity = reader.readInt();
    final id = reader.readString();

    return CartItem(id: id, product: product, quantity: quantity);
  }

  @override
  void write(BinaryWriter writer, CartItem obj) {
    writer.write(obj.product);
    writer.writeInt(obj.quantity);
    writer.writeString(obj.id);
  }
}

/// Hive adapter for Product persistence
class ProductAdapter extends TypeAdapter<Product> {
  @override
  final int typeId = 0;

  @override
  Product read(BinaryReader reader) {
    return Product(
      id: reader.readString(),
      name: reader.readString(),
      description: reader.readString(),
      price: reader.readDouble(),
      originalPrice: reader.readDouble(),
      imageUrl: reader.readString(),
      category: reader.readString(),
      rating: reader.readDouble(),
      reviewCount: reader.readInt(),
      stock: reader.readInt(),
    );
  }

  @override
  void write(BinaryWriter writer, Product obj) {
    writer.writeString(obj.id);
    writer.writeString(obj.name);
    writer.writeString(obj.description);
    writer.writeDouble(obj.price);
    writer.writeDouble(obj.originalPrice ?? 0.0);
    writer.writeString(obj.imageUrl);
    writer.writeString(obj.category);
    writer.writeDouble(obj.rating);
    writer.writeInt(obj.reviewCount);
    writer.writeInt(obj.stock);
  }
}
