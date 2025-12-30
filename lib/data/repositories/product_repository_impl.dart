import '../../domain/entities/product.dart';
import '../datasources/product_local_data_source.dart';

/// Abstract repository for products
abstract class ProductRepository {
  Future<List<Product>> getProducts();
  Future<Product?> getProductById(String id);
}

/// Implementation of ProductRepository
class ProductRepositoryImpl implements ProductRepository {
  final ProductLocalDataSource _localDataSource;

  ProductRepositoryImpl({required ProductLocalDataSource localDataSource})
    : _localDataSource = localDataSource;

  /// Get all products
  @override
  Future<List<Product>> getProducts() async {
    final models = await _localDataSource.getProducts();
    return models.map((model) => model.toDomain()).toList();
  }

  /// Get product by ID
  @override
  Future<Product?> getProductById(String id) async {
    final products = await getProducts();
    try {
      return products.firstWhere((product) => product.id == id);
    } catch (e) {
      return null;
    }
  }
}
