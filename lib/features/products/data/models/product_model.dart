import '../../domain/entities/product_entity.dart';

/// Modelo de Producto - Capa de datos
class ProductModel extends ProductEntity {
  const ProductModel({
    required super.id,
    required super.title,
    required super.description,
    required super.price,
    required super.imageUrl,
    required super.category,
    super.rating,
    super.reviewCount,
    super.inStock,
    super.latitude,
    super.longitude,
  });

  /// Crear desde JSON (API estilo FakeStore)
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: json['image'] as String? ?? json['thumbnail'] as String? ?? '',
      category: json['category'] as String? ?? 'General',
      rating: (json['rating']?['rate'] as num?)?.toDouble() ??
          (json['rating'] as num?)?.toDouble() ??
          0.0,
      reviewCount:
          json['rating']?['count'] as int? ?? json['stock'] as int? ?? 0,
      inStock: json['stock'] != null ? (json['stock'] as int) > 0 : true,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
    );
  }

  /// Crear desde JSON de DummyJSON API
  factory ProductModel.fromDummyJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      imageUrl: json['thumbnail'] as String? ??
          (json['images'] as List?)?.first as String? ??
          '',
      category: json['category'] as String? ?? 'General',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['stock'] as int? ?? 0,
      inStock: json['stock'] != null ? (json['stock'] as int) > 0 : true,
      latitude: null,
      longitude: null,
    );
  }

  /// Convertir a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'image': imageUrl,
      'category': category,
      'rating': {
        'rate': rating,
        'count': reviewCount,
      },
      'in_stock': inStock,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  /// Crear desde entidad
  factory ProductModel.fromEntity(ProductEntity entity) {
    return ProductModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      price: entity.price,
      imageUrl: entity.imageUrl,
      category: entity.category,
      rating: entity.rating,
      reviewCount: entity.reviewCount,
      inStock: entity.inStock,
      latitude: entity.latitude,
      longitude: entity.longitude,
    );
  }

  /// Crear copia con cambios
  ProductModel copyWith({
    String? id,
    String? title,
    String? description,
    double? price,
    String? imageUrl,
    String? category,
    double? rating,
    int? reviewCount,
    bool? inStock,
    double? latitude,
    double? longitude,
  }) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      inStock: inStock ?? this.inStock,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}
