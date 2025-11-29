import '../../data/models/user_model.dart';

/// Interfaz para el datasource remoto de autenticación
abstract class AuthRemoteDataSource {
  /// Iniciar sesión con credenciales
  Future<UserModel> loginWithCredentials({
    required String email,
    required String password,
  });

  /// Iniciar sesión con Google
  Future<UserModel> loginWithGoogle();

  /// Iniciar sesión con Facebook
  Future<UserModel> loginWithFacebook();

  /// Cerrar sesión
  Future<void> logout();

  /// Registrar nuevo usuario
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  });

  /// Recuperar contraseña
  Future<void> recoverPassword(String email);
}
