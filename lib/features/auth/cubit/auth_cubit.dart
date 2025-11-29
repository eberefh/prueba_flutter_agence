import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'dart:developer' as developer;

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email', 'profile'],
  );

  AuthCubit() : super(AuthInitial());

  // Simula el inicio de sesión con credenciales
  void loginWithCredentials(String user, String pass) {
    if (user.isNotEmpty && pass.isNotEmpty) {
      emit(AuthAuthenticated(user));
    } else {
      emit(const AuthError('Credenciales inválidas'));
    }
  }

  // Google Sign In
  Future<void> signInWithGoogle() async {
    try {
      developer.log('Iniciando Google Sign In...');

      // Cerrar sesión anterior si existe
      await _googleSignIn.signOut();

      final googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        developer.log('Google Sign In cancelado por el usuario');
        emit(AuthUnauthenticated());
        return;
      }

      developer.log('Google Sign In exitoso: ${googleUser.displayName}');
      emit(AuthAuthenticated(googleUser.displayName ?? googleUser.email));
    } catch (e, stackTrace) {
      developer.log('Error en Google Sign In: $e',
          error: e, stackTrace: stackTrace);
      String errorMessage = 'Error al iniciar sesión con Google';

      if (e.toString().contains('sign_in_canceled')) {
        errorMessage = 'Inicio de sesión cancelado';
      } else if (e.toString().contains('network_error')) {
        errorMessage = 'Error de conexión. Verifica tu internet.';
      } else if (e.toString().contains('ApiException: 10')) {
        errorMessage = 'Error de configuración. Contacta soporte.';
      } else if (e.toString().contains('ApiException: 12500')) {
        errorMessage =
            'Error de Google Play Services. Actualiza tu dispositivo.';
      }

      emit(AuthError(errorMessage));
    }
  }

  // Facebook Sign In
  Future<void> signInWithFacebook() async {
    try {
      developer.log('Iniciando Facebook Sign In...');

      // Cerrar sesión anterior si existe
      await FacebookAuth.instance.logOut();

      final result = await FacebookAuth.instance.login(
        permissions: ['email', 'public_profile'],
      );

      developer.log('Facebook Login status: ${result.status}');

      if (result.status == LoginStatus.success) {
        final data = await FacebookAuth.instance.getUserData();
        developer.log('Facebook Sign In exitoso: ${data['name']}');
        emit(
            AuthAuthenticated(data['name'] ?? data['email'] ?? 'FacebookUser'));
      } else if (result.status == LoginStatus.cancelled) {
        developer.log('Facebook Sign In cancelado');
        emit(AuthUnauthenticated());
      } else {
        developer.log('Facebook Sign In falló: ${result.message}');
        emit(AuthError(
            result.message ?? 'Error al iniciar sesión con Facebook'));
      }
    } catch (e, stackTrace) {
      developer.log('Error en Facebook Sign In: $e',
          error: e, stackTrace: stackTrace);
      String errorMessage = 'Error al iniciar sesión con Facebook';

      if (e.toString().contains('canceled')) {
        errorMessage = 'Inicio de sesión cancelado';
      } else if (e.toString().contains('CONNECTION_FAILURE')) {
        errorMessage = 'Error de conexión. Verifica tu internet.';
      }

      emit(AuthError(errorMessage));
    }
  }

  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
    } catch (e) {
      developer.log('Error al cerrar sesión de Google: $e');
    }
    try {
      await FacebookAuth.instance.logOut();
    } catch (e) {
      developer.log('Error al cerrar sesión de Facebook: $e');
    }
    emit(AuthUnauthenticated());
  }
}
