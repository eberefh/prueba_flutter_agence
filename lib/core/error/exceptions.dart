/// Excepción del servidor
class ServerException implements Exception {
  final String message;
  final int? statusCode;

  ServerException({this.message = 'Error del servidor', this.statusCode});

  @override
  String toString() => 'ServerException: $message (código: $statusCode)';
}

/// Excepción de caché
class CacheException implements Exception {
  final String message;

  CacheException({this.message = 'Error de caché'});

  @override
  String toString() => 'CacheException: $message';
}

/// Excepción de autenticación
class AuthException implements Exception {
  final String message;
  final String? code;

  AuthException({this.message = 'Error de autenticación', this.code});

  @override
  String toString() => 'AuthException: $message (código: $code)';
}

/// Excepción de red
class NetworkException implements Exception {
  final String message;

  NetworkException({this.message = 'Sin conexión a internet'});

  @override
  String toString() => 'NetworkException: $message';
}
