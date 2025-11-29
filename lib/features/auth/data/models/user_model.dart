import '../../domain/entities/user_entity.dart';

/// Modelo de Usuario - Capa de datos
class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    super.photoUrl,
    required super.authProvider,
  });

  /// Crear desde JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      photoUrl: json['photo_url'] as String?,
      authProvider: AuthProvider.values.firstWhere(
        (e) => e.name == json['auth_provider'],
        orElse: () => AuthProvider.email,
      ),
    );
  }

  /// Convertir a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'photo_url': photoUrl,
      'auth_provider': authProvider.name,
    };
  }

  /// Crear desde entidad
  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      name: entity.name,
      email: entity.email,
      photoUrl: entity.photoUrl,
      authProvider: entity.authProvider,
    );
  }

  /// Crear copia con cambios
  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? photoUrl,
    AuthProvider? authProvider,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      authProvider: authProvider ?? this.authProvider,
    );
  }
}
