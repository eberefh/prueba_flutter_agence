part of 'products_cubit.dart';

abstract class ProductsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProductsInitial extends ProductsState {}
class ProductsLoaded extends ProductsState {
  final List<Map<String,String>> products;
  final bool hasMore;
  ProductsLoaded(this.products, {this.hasMore = false});
  @override
  List<Object?> get props => [products, hasMore];
}
