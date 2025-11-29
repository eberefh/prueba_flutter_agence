import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/get_current_user.dart';
import '../../domain/usecases/login_with_credentials.dart';
import '../../domain/usecases/login_with_facebook.dart';
import '../../domain/usecases/login_with_google.dart';
import '../../domain/usecases/logout.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginWithCredentialsUseCase loginWithCredentials;
  final LoginWithGoogleUseCase loginWithGoogle;
  final LoginWithFacebookUseCase loginWithFacebook;
  final LogoutUseCase logout;
  final GetCurrentUserUseCase getCurrentUser;

  AuthCubit({
    required this.loginWithCredentials,
    required this.loginWithGoogle,
    required this.loginWithFacebook,
    required this.logout,
    required this.getCurrentUser,
  }) : super(AuthInitial());

  /// Verificar si hay sesión activa al iniciar
  Future<void> checkAuthStatus() async {
    emit(AuthLoading());

    final result = await getCurrentUser(const NoParams());

    result.fold(
      (failure) => emit(AuthUnauthenticated()),
      (user) {
        if (user != null) {
          emit(AuthAuthenticated(user));
        } else {
          emit(AuthUnauthenticated());
        }
      },
    );
  }

  /// Iniciar sesión con credenciales
  Future<void> signInWithCredentials(String email, String password) async {
    emit(AuthLoading());

    final result = await loginWithCredentials(
      LoginParams(email: email, password: password),
    );

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  /// Iniciar sesión con Google
  Future<void> signInWithGoogle() async {
    emit(AuthLoading());

    final result = await loginWithGoogle(const NoParams());

    result.fold(
      (failure) {
        // No emitir error si fue cancelado
        if (failure.message.toLowerCase().contains('cancelad')) {
          emit(AuthUnauthenticated());
        } else {
          emit(AuthError(failure.message));
        }
      },
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  /// Iniciar sesión con Facebook
  Future<void> signInWithFacebook() async {
    emit(AuthLoading());

    final result = await loginWithFacebook(const NoParams());

    result.fold(
      (failure) {
        if (failure.message.toLowerCase().contains('cancelad')) {
          emit(AuthUnauthenticated());
        } else {
          emit(AuthError(failure.message));
        }
      },
      (user) => emit(AuthAuthenticated(user)),
    );
  }

  /// Cerrar sesión
  Future<void> signOut() async {
    emit(AuthLoading());

    final result = await logout(const NoParams());

    result.fold(
      (failure) => emit(AuthError(failure.message)),
      (_) => emit(AuthUnauthenticated()),
    );
  }
}
