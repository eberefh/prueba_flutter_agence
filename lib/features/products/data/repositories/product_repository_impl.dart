import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/datasources/product_local_datasource.dart';
import '../../domain/datasources/product_remote_datasource.dart';
import '../models/product_model.dart';

/// Implementación del repositorio de productos
class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  final ProductLocalDataSource localDataSource;

  ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts({
    required int page,
    required int limit,
    String? category,
    String? searchQuery,
  }) async {
    try {
      final products = await remoteDataSource.getProducts(
        page: page,
        limit: limit,
        category: category,
        searchQuery: searchQuery,
      );

      // Cachear primera página
      if (page == 1) {
        await localDataSource.cacheProducts(products);
      }

      return Right(products);
    } on ServerException catch (e) {
      // Intentar obtener del caché si falla
      if (page == 1) {
        final cachedProducts = await localDataSource.getCachedProducts();
        if (cachedProducts.isNotEmpty) {
          return Right(cachedProducts);
        }
      }
      return Left(ServerFailure(message: e.message, code: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> getProductById(String id) async {
    try {
      final product = await remoteDataSource.getProductById(id);
      return Right(product);
    } on ServerException catch (e) {
      // Buscar en caché
      final cachedProducts = await localDataSource.getCachedProducts();
      final cached = cachedProducts.where((p) => p.id == id).firstOrNull;
      if (cached != null) {
        return Right(cached);
      }
      return Left(ServerFailure(message: e.message, code: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getProductsByCategory(
      String category) async {
    try {
      final products = await remoteDataSource.getProductsByCategory(category);
      return Right(products);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> searchProducts(
      String query) async {
    try {
      final products = await remoteDataSource.searchProducts(query);
      return Right(products);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<String>>> getCategories() async {
    try {
      final categories = await remoteDataSource.getCategories();
      return Right(categories);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.statusCode));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> addToFavorites(String productId) async {
    try {
      await localDataSource.addToFavorites(productId);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> removeFromFavorites(String productId) async {
    try {
      await localDataSource.removeFromFavorites(productId);
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getFavorites() async {
    try {
      final favoriteIds = await localDataSource.getFavoriteIds();
      final cachedProducts = await localDataSource.getCachedProducts();

      final favorites =
          cachedProducts.where((p) => favoriteIds.contains(p.id)).toList();

      // Si no hay en caché, obtener de la API
      if (favorites.isEmpty && favoriteIds.isNotEmpty) {
        final List<ProductModel> fetchedProducts = [];
        for (final id in favoriteIds) {
          try {
            final product = await remoteDataSource.getProductById(id);
            fetchedProducts.add(product);
          } catch (_) {
            // Ignorar productos que no se puedan obtener
          }
        }
        return Right(fetchedProducts);
      }

      return Right(favorites);
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> purchaseProduct(String productId) async {
    try {
      // Simular compra
      await Future.delayed(const Duration(milliseconds: 500));
      await localDataSource.savePurchasedProduct(productId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
