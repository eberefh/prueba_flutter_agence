part of 'products_cubit.dart';

abstract class ProductsState extends Equatable {
  const ProductsState();

  @override
  List<Object?> get props => [];
}

// Estados de lista de productos
class ProductsInitial extends ProductsState {}

class ProductsLoading extends ProductsState {}

class ProductsLoaded extends ProductsState {
  final List<ProductEntity> products;
  final bool hasMore;
  final bool isSearchResult;

  const ProductsLoaded({
    required this.products,
    required this.hasMore,
    this.isSearchResult = false,
  });

  @override
  List<Object> get props => [products, hasMore, isSearchResult];
}

class ProductsError extends ProductsState {
  final String message;

  const ProductsError(this.message);

  @override
  List<Object> get props => [message];
}

// Estados de detalle de producto
class ProductDetailLoading extends ProductsState {}

class ProductDetailLoaded extends ProductsState {
  final ProductEntity product;

  const ProductDetailLoaded(this.product);

  @override
  List<Object> get props => [product];
}

class ProductDetailError extends ProductsState {
  final String message;

  const ProductDetailError(this.message);

  @override
  List<Object> get props => [message];
}

// Estados de compra
class PurchaseLoading extends ProductsState {}

class PurchaseSuccess extends ProductsState {}

class PurchaseError extends ProductsState {
  final String message;

  const PurchaseError(this.message);

  @override
  List<Object> get props => [message];
}
