import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';

/// Repositorio de autenticación - Contrato del dominio
abstract class AuthRepository {
  /// Iniciar sesión con email y contraseña
  Future<Either<Failure, UserEntity>> loginWithCredentials({
    required String email,
    required String password,
  });

  /// Iniciar sesión con Google
  Future<Either<Failure, UserEntity>> loginWithGoogle();

  /// Iniciar sesión con Facebook
  Future<Either<Failure, UserEntity>> loginWithFacebook();

  /// Cerrar sesión
  Future<Either<Failure, void>> logout();

  /// Obtener usuario actual (si hay sesión activa)
  Future<Either<Failure, UserEntity?>> getCurrentUser();

  /// Verificar si hay sesión activa
  Future<bool> isLoggedIn();

  /// Registrar nuevo usuario
  Future<Either<Failure, UserEntity>> register({
    required String name,
    required String email,
    required String password,
  });

  /// Recuperar contraseña
  Future<Either<Failure, void>> recoverPassword(String email);
}
