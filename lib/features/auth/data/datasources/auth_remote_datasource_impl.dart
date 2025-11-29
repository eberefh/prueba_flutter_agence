import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'dart:developer' as developer;
import '../../../../core/error/exceptions.dart';
import '../../domain/entities/user_entity.dart';
import '../models/user_model.dart';
import '../../domain/datasources/auth_remote_datasource.dart';

/// Implementación del datasource remoto de autenticación
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final GoogleSignIn _googleSignIn;
  final FacebookAuth _facebookAuth;

  AuthRemoteDataSourceImpl({
    GoogleSignIn? googleSignIn,
    FacebookAuth? facebookAuth,
  })  : _googleSignIn =
            googleSignIn ?? GoogleSignIn(scopes: ['email', 'profile']),
        _facebookAuth = facebookAuth ?? FacebookAuth.instance;

  @override
  Future<UserModel> loginWithCredentials({
    required String email,
    required String password,
  }) async {
    // Simulación de login con credenciales
    // En producción, esto se conectaría a tu backend
    await Future.delayed(const Duration(milliseconds: 500));

    if (email.isEmpty || password.isEmpty) {
      throw AuthException(
        message: 'Email y contraseña son requeridos',
        code: 'INVALID_CREDENTIALS',
      );
    }

    // Simulación de validación básica
    if (password.length < 4) {
      throw AuthException(
        message: 'Contraseña incorrecta',
        code: 'WRONG_PASSWORD',
      );
    }

    // Usuario simulado para demo
    return UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: email.split('@').first,
      email: email,
      photoUrl: null,
      authProvider: AuthProvider.email,
    );
  }

  @override
  Future<UserModel> loginWithGoogle() async {
    try {
      developer.log('AuthRemoteDataSource: Iniciando Google Sign In...');

      // Cerrar sesión anterior si existe
      await _googleSignIn.signOut();

      final googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        throw AuthException(
          message: 'Inicio de sesión cancelado',
          code: 'CANCELLED',
        );
      }

      developer.log(
          'AuthRemoteDataSource: Google Sign In exitoso: ${googleUser.displayName}');

      return UserModel(
        id: googleUser.id,
        name: googleUser.displayName ?? 'Usuario Google',
        email: googleUser.email,
        photoUrl: googleUser.photoUrl,
        authProvider: AuthProvider.google,
      );
    } catch (e) {
      developer.log('AuthRemoteDataSource: Error en Google Sign In: $e');

      String message = 'Error al iniciar sesión con Google';
      String code = 'GOOGLE_SIGN_IN_FAILED';

      if (e.toString().contains('sign_in_canceled')) {
        message = 'Inicio de sesión cancelado';
        code = 'CANCELLED';
      } else if (e.toString().contains('network_error')) {
        message = 'Error de conexión. Verifica tu internet.';
        code = 'NETWORK_ERROR';
      } else if (e.toString().contains('ApiException: 10')) {
        message = 'Error de configuración SHA-1. Contacta soporte.';
        code = 'CONFIGURATION_ERROR';
      } else if (e.toString().contains('ApiException: 12500')) {
        message = 'Error de Google Play Services. Actualiza tu dispositivo.';
        code = 'PLAY_SERVICES_ERROR';
      }

      throw AuthException(message: message, code: code);
    }
  }

  @override
  Future<UserModel> loginWithFacebook() async {
    try {
      developer.log('AuthRemoteDataSource: Iniciando Facebook Sign In...');

      // Cerrar sesión anterior si existe
      await _facebookAuth.logOut();

      final result = await _facebookAuth.login(
        permissions: ['email', 'public_profile'],
      );

      developer
          .log('AuthRemoteDataSource: Facebook Login status: ${result.status}');

      if (result.status == LoginStatus.success) {
        final userData = await _facebookAuth.getUserData();
        developer.log(
            'AuthRemoteDataSource: Facebook Sign In exitoso: ${userData['name']}');

        return UserModel(
          id: userData['id'] ?? 'fb_${DateTime.now().millisecondsSinceEpoch}',
          name: userData['name'] ?? 'Usuario Facebook',
          email: userData['email'] ?? '',
          photoUrl: userData['picture']?['data']?['url'],
          authProvider: AuthProvider.facebook,
        );
      } else if (result.status == LoginStatus.cancelled) {
        throw AuthException(
          message: 'Inicio de sesión cancelado',
          code: 'CANCELLED',
        );
      } else {
        throw AuthException(
          message: result.message ?? 'Error al iniciar sesión con Facebook',
          code: 'FACEBOOK_LOGIN_FAILED',
        );
      }
    } catch (e) {
      if (e is AuthException) rethrow;

      developer.log('AuthRemoteDataSource: Error en Facebook Sign In: $e');

      String message = 'Error al iniciar sesión con Facebook';
      if (e.toString().contains('Invalid application ID')) {
        message = 'Error de configuración de Facebook. Contacta soporte.';
      }

      throw AuthException(message: message, code: 'FACEBOOK_ERROR');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _googleSignIn.signOut();
    } catch (e) {
      developer.log('Error al cerrar sesión de Google: $e');
    }

    try {
      await _facebookAuth.logOut();
    } catch (e) {
      developer.log('Error al cerrar sesión de Facebook: $e');
    }
  }

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    // Simulación de registro
    await Future.delayed(const Duration(milliseconds: 800));

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      throw AuthException(
        message: 'Todos los campos son requeridos',
        code: 'INVALID_DATA',
      );
    }

    if (password.length < 6) {
      throw AuthException(
        message: 'La contraseña debe tener al menos 6 caracteres',
        code: 'WEAK_PASSWORD',
      );
    }

    return UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      photoUrl: null,
      authProvider: AuthProvider.email,
    );
  }

  @override
  Future<void> recoverPassword(String email) async {
    // Simulación de recuperación de contraseña
    await Future.delayed(const Duration(milliseconds: 500));

    if (email.isEmpty || !email.contains('@')) {
      throw AuthException(
        message: 'Ingresa un email válido',
        code: 'INVALID_EMAIL',
      );
    }

    // En producción, enviaría un email de recuperación
    developer.log('Email de recuperación enviado a: $email');
  }
}
