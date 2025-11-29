import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/product_entity.dart';

/// Repositorio de productos - Contrato del dominio
abstract class ProductRepository {
  /// Obtener lista de productos con paginación
  Future<Either<Failure, List<ProductEntity>>> getProducts({
    required int page,
    required int limit,
    String? category,
    String? searchQuery,
  });

  /// Obtener un producto por ID
  Future<Either<Failure, ProductEntity>> getProductById(String id);

  /// Obtener productos por categoría
  Future<Either<Failure, List<ProductEntity>>> getProductsByCategory(
      String category);

  /// Buscar productos
  Future<Either<Failure, List<ProductEntity>>> searchProducts(String query);

  /// Obtener categorías disponibles
  Future<Either<Failure, List<String>>> getCategories();

  /// Guardar producto en favoritos (local)
  Future<Either<Failure, void>> addToFavorites(String productId);

  /// Eliminar producto de favoritos
  Future<Either<Failure, void>> removeFromFavorites(String productId);

  /// Obtener productos favoritos
  Future<Either<Failure, List<ProductEntity>>> getFavorites();

  /// Comprar producto
  Future<Either<Failure, void>> purchaseProduct(String productId);
}
