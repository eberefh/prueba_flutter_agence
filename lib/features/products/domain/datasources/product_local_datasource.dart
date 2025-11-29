import '../../data/models/product_model.dart';

/// Interfaz para el datasource local de productos (caché y favoritos)
abstract class ProductLocalDataSource {
  /// Guardar productos en caché
  Future<void> cacheProducts(List<ProductModel> products);

  /// Obtener productos del caché
  Future<List<ProductModel>> getCachedProducts();

  /// Agregar a favoritos
  Future<void> addToFavorites(String productId);

  /// Eliminar de favoritos
  Future<void> removeFromFavorites(String productId);

  /// Obtener IDs de favoritos
  Future<List<String>> getFavoriteIds();

  /// Verificar si es favorito
  Future<bool> isFavorite(String productId);

  /// Guardar producto comprado
  Future<void> savePurchasedProduct(String productId);

  /// Obtener productos comprados
  Future<List<String>> getPurchasedProductIds();
}
