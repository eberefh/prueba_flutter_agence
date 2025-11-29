import 'package:equatable/equatable.dart';

/// Clase base para todos los fallos de la aplicación
abstract class Failure extends Equatable {
  final String message;
  final int? code;

  const Failure({required this.message, this.code});

  @override
  List<Object?> get props => [message, code];
}

/// Fallo del servidor
class ServerFailure extends Failure {
  const ServerFailure({super.message = 'Error del servidor', super.code});
}

/// Fallo de caché
class CacheFailure extends Failure {
  const CacheFailure({super.message = 'Error de caché', super.code});
}

/// Fallo de autenticación
class AuthFailure extends Failure {
  const AuthFailure({super.message = 'Error de autenticación', super.code});
}

/// Fallo de conexión
class NetworkFailure extends Failure {
  const NetworkFailure({super.message = 'Sin conexión a internet', super.code});
}

/// Fallo de credenciales inválidas
class InvalidCredentialsFailure extends Failure {
  const InvalidCredentialsFailure(
      {super.message = 'Credenciales inválidas', super.code});
}

/// Fallo cuando el usuario cancela la operación
class CancelledFailure extends Failure {
  const CancelledFailure({super.message = 'Operación cancelada', super.code});
}

/// Fallo de configuración
class ConfigurationFailure extends Failure {
  const ConfigurationFailure(
      {super.message = 'Error de configuración', super.code});
}
