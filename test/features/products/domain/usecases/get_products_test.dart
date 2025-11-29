import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:dartz/dartz.dart';
import 'package:tienda_agence/core/error/failures.dart';
import 'package:tienda_agence/features/products/domain/entities/product_entity.dart';
import 'package:tienda_agence/features/products/domain/repositories/product_repository.dart';
import 'package:tienda_agence/features/products/domain/usecases/get_products.dart';

import 'get_products_test.mocks.dart';

@GenerateMocks([ProductRepository])
void main() {
  late GetProductsUseCase useCase;
  late MockProductRepository mockRepository;

  setUp(() {
    mockRepository = MockProductRepository();
    useCase = GetProductsUseCase(mockRepository);
  });

  final tProducts = [
    const ProductEntity(
      id: '1',
      title: 'Product 1',
      description: 'Description 1',
      price: 99.99,
      imageUrl: 'https://example.com/image1.jpg',
      category: 'Electronics',
      rating: 4.5,
    ),
    const ProductEntity(
      id: '2',
      title: 'Product 2',
      description: 'Description 2',
      price: 149.99,
      imageUrl: 'https://example.com/image2.jpg',
      category: 'Electronics',
      rating: 4.0,
    ),
  ];

  test('should get products from repository', () async {
    // arrange
    when(mockRepository.getProducts(
      page: anyNamed('page'),
      limit: anyNamed('limit'),
      category: anyNamed('category'),
      searchQuery: anyNamed('searchQuery'),
    )).thenAnswer((_) async => Right(tProducts));

    // act
    final result = await useCase(const GetProductsParams(
      page: 1,
      limit: 20,
    ));

    // assert
    expect(result, Right(tProducts));
    verify(mockRepository.getProducts(
      page: 1,
      limit: 20,
      category: null,
      searchQuery: null,
    ));
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return failure when repository fails', () async {
    // arrange
    when(mockRepository.getProducts(
      page: anyNamed('page'),
      limit: anyNamed('limit'),
      category: anyNamed('category'),
      searchQuery: anyNamed('searchQuery'),
    )).thenAnswer((_) async => const Left(ServerFailure()));

    // act
    final result = await useCase(const GetProductsParams(page: 1, limit: 20));

    // assert
    expect(result, const Left(ServerFailure()));
  });

  test('should filter by category when provided', () async {
    // arrange
    when(mockRepository.getProducts(
      page: anyNamed('page'),
      limit: anyNamed('limit'),
      category: anyNamed('category'),
      searchQuery: anyNamed('searchQuery'),
    )).thenAnswer((_) async => Right(tProducts));

    // act
    final result = await useCase(const GetProductsParams(
      page: 1,
      limit: 20,
      category: 'Electronics',
    ));

    // assert
    expect(result.isRight(), true);
    verify(mockRepository.getProducts(
      page: 1,
      limit: 20,
      category: 'Electronics',
      searchQuery: null,
    ));
  });

  test('should search products when query provided', () async {
    // arrange
    when(mockRepository.getProducts(
      page: anyNamed('page'),
      limit: anyNamed('limit'),
      category: anyNamed('category'),
      searchQuery: anyNamed('searchQuery'),
    )).thenAnswer((_) async => Right(tProducts));

    // act
    final result = await useCase(const GetProductsParams(
      page: 1,
      limit: 20,
      searchQuery: 'phone',
    ));

    // assert
    expect(result.isRight(), true);
    verify(mockRepository.getProducts(
      page: 1,
      limit: 20,
      category: null,
      searchQuery: 'phone',
    ));
  });
}
