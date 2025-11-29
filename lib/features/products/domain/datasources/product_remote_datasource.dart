import '../../data/models/product_model.dart';

/// Interfaz para el datasource remoto de productos
abstract class ProductRemoteDataSource {
  /// Obtener productos con paginación
  Future<List<ProductModel>> getProducts({
    required int page,
    required int limit,
    String? category,
    String? searchQuery,
  });

  /// Obtener un producto por ID
  Future<ProductModel> getProductById(String id);

  /// Obtener productos por categoría
  Future<List<ProductModel>> getProductsByCategory(String category);

  /// Buscar productos
  Future<List<ProductModel>> searchProducts(String query);

  /// Obtener categorías disponibles
  Future<List<String>> getCategories();
}
