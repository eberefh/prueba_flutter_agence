import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/product_model.dart';
import '../../domain/datasources/product_local_datasource.dart';

/// Implementación del datasource local de productos
class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  final SharedPreferences _prefs;
  static const String _cachedProductsKey = 'CACHED_PRODUCTS';
  static const String _favoritesKey = 'FAVORITE_PRODUCTS';
  static const String _purchasedKey = 'PURCHASED_PRODUCTS';

  ProductLocalDataSourceImpl(this._prefs);

  @override
  Future<void> cacheProducts(List<ProductModel> products) async {
    final jsonList = products.map((p) => p.toJson()).toList();
    await _prefs.setString(_cachedProductsKey, jsonEncode(jsonList));
  }

  @override
  Future<List<ProductModel>> getCachedProducts() async {
    final jsonString = _prefs.getString(_cachedProductsKey);
    if (jsonString == null) return [];

    try {
      final jsonList = jsonDecode(jsonString) as List;
      return jsonList
          .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> addToFavorites(String productId) async {
    final favorites = await getFavoriteIds();
    if (!favorites.contains(productId)) {
      favorites.add(productId);
      await _prefs.setStringList(_favoritesKey, favorites);
    }
  }

  @override
  Future<void> removeFromFavorites(String productId) async {
    final favorites = await getFavoriteIds();
    favorites.remove(productId);
    await _prefs.setStringList(_favoritesKey, favorites);
  }

  @override
  Future<List<String>> getFavoriteIds() async {
    return _prefs.getStringList(_favoritesKey) ?? [];
  }

  @override
  Future<bool> isFavorite(String productId) async {
    final favorites = await getFavoriteIds();
    return favorites.contains(productId);
  }

  @override
  Future<void> savePurchasedProduct(String productId) async {
    final purchased = await getPurchasedProductIds();
    if (!purchased.contains(productId)) {
      purchased.add(productId);
      await _prefs.setStringList(_purchasedKey, purchased);
    }
  }

  @override
  Future<List<String>> getPurchasedProductIds() async {
    return _prefs.getStringList(_purchasedKey) ?? [];
  }
}
