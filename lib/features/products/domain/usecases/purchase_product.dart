import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/product_repository.dart';

/// Caso de uso para comprar un producto
class PurchaseProductUseCase implements UseCase<void, String> {
  final ProductRepository repository;

  PurchaseProductUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(String productId) {
    return repository.purchaseProduct(productId);
  }
}
