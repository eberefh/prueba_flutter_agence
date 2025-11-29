import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit() : super(ProductsInitial());

  final List<Map<String, String>> _all = List.generate(
      100,
      (i) => {
            'id': '$i',
            'title': 'Producto #$i',
            'image': 'https://picsum.photos/200/200?random=$i'
          });

  static const int pageSize = 20;
  int _page = 0;

  void loadInitial() {
    _page = 0;
    final first = _all.take(pageSize).toList();
    emit(ProductsLoaded(first, hasMore: _all.length > first.length));
  }

  void loadMore() {
    final start = _page * pageSize + pageSize;
    if (start >= _all.length) return;
    _page++;
    final next = _all.skip(_page * pageSize).take(pageSize).toList();
    final current = state is ProductsLoaded
        ? List<Map<String, String>>.from((state as ProductsLoaded).products)
        : <Map<String, String>>[];
    current.addAll(next.cast<Map<String, String>>());
    emit(ProductsLoaded(current, hasMore: current.length < _all.length));
  }
}
