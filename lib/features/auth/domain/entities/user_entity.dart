import 'package:equatable/equatable.dart';

/// Entidad de Usuario - Capa de dominio
class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String? photoUrl;
  final AuthProvider authProvider;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl,
    required this.authProvider,
  });

  @override
  List<Object?> get props => [id, name, email, photoUrl, authProvider];
}

/// Proveedor de autenticación
enum AuthProvider {
  email,
  google,
  facebook,
}
