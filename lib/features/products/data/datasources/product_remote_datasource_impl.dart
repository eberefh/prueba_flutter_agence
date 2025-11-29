import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import 'dart:developer' as developer;
import '../../../../core/error/exceptions.dart';
import '../models/product_model.dart';
import '../../domain/datasources/product_remote_datasource.dart';

/// Implementación del datasource remoto de productos usando DummyJSON API
class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final http.Client _client;
  static const String _baseUrl = 'https://dummyjson.com';

  ProductRemoteDataSourceImpl({http.Client? client})
      : _client = client ?? http.Client();

  @override
  Future<List<ProductModel>> getProducts({
    required int page,
    required int limit,
    String? category,
    String? searchQuery,
  }) async {
    try {
      final skip = (page - 1) * limit;
      String url;

      if (searchQuery != null && searchQuery.isNotEmpty) {
        url =
            '$_baseUrl/products/search?q=$searchQuery&limit=$limit&skip=$skip';
      } else if (category != null && category.isNotEmpty) {
        url = '$_baseUrl/products/category/$category?limit=$limit&skip=$skip';
      } else {
        url = '$_baseUrl/products?limit=$limit&skip=$skip';
      }

      developer.log('ProductRemoteDataSource: Fetching from $url');

      final response = await _client.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final productsJson = data['products'] as List;

        // Agregar coordenadas aleatorias para el mapa (simulación)
        final random = Random();

        return productsJson.map((json) {
          final product = ProductModel.fromDummyJson(json);
          // Agregar coordenadas aleatorias cerca de una ubicación base
          return product.copyWith(
            // Use São Paulo, Brazil as base coordinates instead of Mexico City
            latitude: -23.55052 + (random.nextDouble() - 0.5) * 0.1,
            longitude: -46.633308 + (random.nextDouble() - 0.5) * 0.1,
          );
        }).toList();
      } else {
        throw ServerException(
          message: 'Error al obtener productos',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      developer.log('ProductRemoteDataSource Error: $e');
      throw ServerException(message: 'Error de conexión: $e');
    }
  }

  @override
  Future<ProductModel> getProductById(String id) async {
    try {
      final url = '$_baseUrl/products/$id';
      developer.log('ProductRemoteDataSource: Fetching product $id');

      final response = await _client.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final random = Random();
        final product = ProductModel.fromDummyJson(json);

        return product.copyWith(
          // Use São Paulo, Brazil as base coordinates instead of Mexico City
          latitude: -23.55052 + (random.nextDouble() - 0.5) * 0.1,
          longitude: -46.633308 + (random.nextDouble() - 0.5) * 0.1,
        );
      } else if (response.statusCode == 404) {
        throw ServerException(
          message: 'Producto no encontrado',
          statusCode: 404,
        );
      } else {
        throw ServerException(
          message: 'Error al obtener producto',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Error de conexión: $e');
    }
  }

  @override
  Future<List<ProductModel>> getProductsByCategory(String category) async {
    return getProducts(page: 1, limit: 50, category: category);
  }

  @override
  Future<List<ProductModel>> searchProducts(String query) async {
    return getProducts(page: 1, limit: 50, searchQuery: query);
  }

  @override
  Future<List<String>> getCategories() async {
    try {
      final url = '$_baseUrl/products/categories';
      developer.log('ProductRemoteDataSource: Fetching categories');

      final response = await _client.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List;
        return data
            .map((item) {
              if (item is String) return item;
              if (item is Map)
                return item['slug']?.toString() ??
                    item['name']?.toString() ??
                    '';
              return '';
            })
            .where((s) => s.isNotEmpty)
            .toList();
      } else {
        throw ServerException(
          message: 'Error al obtener categorías',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      if (e is ServerException) rethrow;
      throw ServerException(message: 'Error de conexión: $e');
    }
  }
}
