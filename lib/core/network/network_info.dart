import 'package:internet_connection_checker/internet_connection_checker.dart';

/// Interfaz para verificar conexión de red
abstract class NetworkInfo {
  Future<bool> get isConnected;
}

/// Implementación usando internet_connection_checker
class NetworkInfoImpl implements NetworkInfo {
  final InternetConnectionChecker connectionChecker;

  NetworkInfoImpl(this.connectionChecker);

  @override
  Future<bool> get isConnected => connectionChecker.hasConnection;
}
