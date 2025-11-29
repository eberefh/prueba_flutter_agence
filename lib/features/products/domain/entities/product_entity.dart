import 'package:equatable/equatable.dart';

/// Entidad de Producto - Capa de dominio
class ProductEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviewCount;
  final bool inStock;
  final double? latitude;
  final double? longitude;

  const ProductEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.inStock = true,
    this.latitude,
    this.longitude,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        price,
        imageUrl,
        category,
        rating,
        reviewCount,
        inStock,
        latitude,
        longitude,
      ];
}
