import 'package:flutter_test/flutter_test.dart';
import 'package:tienda_agence/features/products/data/models/product_model.dart';
import 'package:tienda_agence/features/products/domain/entities/product_entity.dart';

void main() {
  const tProductModel = ProductModel(
    id: '1',
    title: 'Test Product',
    description: 'Test Description',
    price: 99.99,
    imageUrl: 'https://example.com/image.jpg',
    category: 'Electronics',
    rating: 4.5,
    reviewCount: 100,
    inStock: true,
    latitude: -23.55052,
    longitude: -46.633308,
  );

  final tProductJson = {
    'id': 1,
    'title': 'Test Product',
    'description': 'Test Description',
    'price': 99.99,
    'thumbnail': 'https://example.com/image.jpg',
    'category': 'Electronics',
    'rating': 4.5,
    'stock': 100,
  };

  group('ProductModel', () {
    test('should be a subclass of ProductEntity', () {
      expect(tProductModel, isA<ProductEntity>());
    });

    test('should return a valid model from DummyJSON', () {
      // act
      final result = ProductModel.fromDummyJson(tProductJson);

      // assert
      expect(result.id, '1');
      expect(result.title, 'Test Product');
      expect(result.description, 'Test Description');
      expect(result.price, 99.99);
      expect(result.category, 'Electronics');
      expect(result.rating, 4.5);
      expect(result.reviewCount, 100);
    });

    test('should return a JSON map from model', () {
      // act
      final result = tProductModel.toJson();

      // assert
      expect(result['id'], '1');
      expect(result['title'], 'Test Product');
      expect(result['price'], 99.99);
      expect(result['category'], 'Electronics');
    });

    test('should handle null values gracefully', () {
      final jsonWithNulls = {
        'id': null,
        'title': null,
        'description': null,
        'price': null,
        'thumbnail': null,
        'category': null,
        'rating': null,
        'stock': null,
      };

      // act
      final result = ProductModel.fromDummyJson(jsonWithNulls);

      // assert
      expect(result.id, '');
      expect(result.title, '');
      expect(result.price, 0.0);
      expect(result.category, 'General');
    });

    test('copyWith should create a new instance with updated values', () {
      // act
      final result = tProductModel.copyWith(
        title: 'Updated Product',
        price: 149.99,
      );

      // assert
      expect(result.title, 'Updated Product');
      expect(result.price, 149.99);
      expect(result.id, tProductModel.id);
      expect(result.description, tProductModel.description);
    });
  });
}
