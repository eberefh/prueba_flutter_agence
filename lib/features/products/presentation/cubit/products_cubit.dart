import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/get_product_by_id.dart';
import '../../domain/usecases/purchase_product.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final GetProductsUseCase getProducts;
  final GetProductByIdUseCase getProductById;
  final PurchaseProductUseCase purchaseProduct;

  static const int _pageSize = 20;
  int _currentPage = 1;
  bool _hasMore = true;
  List<ProductEntity> _products = [];
  bool _isLoadingMore = false;

  ProductsCubit({
    required this.getProducts,
    required this.getProductById,
    required this.purchaseProduct,
  }) : super(ProductsInitial());

  /// Cargar productos iniciales
  Future<void> loadInitial() async {
    emit(ProductsLoading());
    _currentPage = 1;
    _hasMore = true;
    _products = [];

    final result = await getProducts(
      GetProductsParams(page: _currentPage, limit: _pageSize),
    );

    result.fold(
      (failure) => emit(ProductsError(failure.message)),
      (products) {
        _products = products;
        _hasMore = products.length >= _pageSize;
        emit(ProductsLoaded(
          products: _products,
          hasMore: _hasMore,
        ));
      },
    );
  }

  /// Cargar más productos (paginación)
  Future<void> loadMore() async {
    if (!_hasMore || _isLoadingMore) return;
    if (state is! ProductsLoaded) return;

    _isLoadingMore = true;
    _currentPage++;

    final result = await getProducts(
      GetProductsParams(page: _currentPage, limit: _pageSize),
    );

    result.fold(
      (failure) {
        _currentPage--;
        _isLoadingMore = false;
      },
      (newProducts) {
        _hasMore = newProducts.length >= _pageSize;
        _products = [..._products, ...newProducts];
        emit(ProductsLoaded(
          products: _products,
          hasMore: _hasMore,
        ));
        _isLoadingMore = false;
      },
    );
  }

  /// Refrescar productos
  Future<void> refresh() async {
    await loadInitial();
  }

  /// Obtener detalle de un producto
  Future<void> loadProductDetail(String productId) async {
    emit(ProductDetailLoading());

    final result = await getProductById(productId);

    result.fold(
      (failure) => emit(ProductDetailError(failure.message)),
      (product) => emit(ProductDetailLoaded(product)),
    );
  }

  /// Comprar un producto
  Future<void> purchase(String productId) async {
    emit(PurchaseLoading());

    final result = await purchaseProduct(productId);

    result.fold(
      (failure) => emit(PurchaseError(failure.message)),
      (_) => emit(PurchaseSuccess()),
    );
  }

  /// Buscar productos
  Future<void> searchProducts(String query) async {
    emit(ProductsLoading());

    final result = await getProducts(
      GetProductsParams(page: 1, limit: 50, searchQuery: query),
    );

    result.fold(
      (failure) => emit(ProductsError(failure.message)),
      (products) {
        emit(ProductsLoaded(
          products: products,
          hasMore: false,
          isSearchResult: true,
        ));
      },
    );
  }

  /// Filtrar por categoría
  Future<void> filterByCategory(String category) async {
    emit(ProductsLoading());

    final result = await getProducts(
      GetProductsParams(page: 1, limit: 50, category: category),
    );

    result.fold(
      (failure) => emit(ProductsError(failure.message)),
      (products) {
        emit(ProductsLoaded(
          products: products,
          hasMore: false,
          isSearchResult: true,
        ));
      },
    );
  }
}
