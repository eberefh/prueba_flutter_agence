import '../../data/models/user_model.dart';

/// Interfaz para el datasource local de autenticación (caché)
abstract class AuthLocalDataSource {
  /// Guardar usuario en caché
  Future<void> cacheUser(UserModel user);

  /// Obtener usuario del caché
  Future<UserModel?> getCachedUser();

  /// Limpiar caché de usuario
  Future<void> clearCache();

  /// Verificar si hay usuario en caché
  Future<bool> hasUser();
}
