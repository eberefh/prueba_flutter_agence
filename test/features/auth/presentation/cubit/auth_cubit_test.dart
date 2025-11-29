import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:dartz/dartz.dart';
import 'package:tienda_agence/core/error/failures.dart';
import 'package:tienda_agence/core/usecases/usecase.dart';
import 'package:tienda_agence/features/auth/domain/entities/user_entity.dart';
import 'package:tienda_agence/features/auth/domain/usecases/get_current_user.dart';
import 'package:tienda_agence/features/auth/domain/usecases/login_with_credentials.dart';
import 'package:tienda_agence/features/auth/domain/usecases/login_with_facebook.dart';
import 'package:tienda_agence/features/auth/domain/usecases/login_with_google.dart';
import 'package:tienda_agence/features/auth/domain/usecases/logout.dart';
import 'package:tienda_agence/features/auth/presentation/cubit/auth_cubit.dart';

import 'auth_cubit_test.mocks.dart';

@GenerateMocks([
  LoginWithCredentialsUseCase,
  LoginWithGoogleUseCase,
  LoginWithFacebookUseCase,
  LogoutUseCase,
  GetCurrentUserUseCase,
])
void main() {
  late AuthCubit cubit;
  late MockLoginWithCredentialsUseCase mockLoginWithCredentials;
  late MockLoginWithGoogleUseCase mockLoginWithGoogle;
  late MockLoginWithFacebookUseCase mockLoginWithFacebook;
  late MockLogoutUseCase mockLogout;
  late MockGetCurrentUserUseCase mockGetCurrentUser;

  const tUser = UserEntity(
    id: '1',
    name: 'Test User',
    email: 'test@example.com',
    authProvider: AuthProvider.email,
  );

  setUp(() {
    mockLoginWithCredentials = MockLoginWithCredentialsUseCase();
    mockLoginWithGoogle = MockLoginWithGoogleUseCase();
    mockLoginWithFacebook = MockLoginWithFacebookUseCase();
    mockLogout = MockLogoutUseCase();
    mockGetCurrentUser = MockGetCurrentUserUseCase();

    cubit = AuthCubit(
      loginWithCredentials: mockLoginWithCredentials,
      loginWithGoogle: mockLoginWithGoogle,
      loginWithFacebook: mockLoginWithFacebook,
      logout: mockLogout,
      getCurrentUser: mockGetCurrentUser,
    );
  });

  tearDown(() {
    cubit.close();
  });

  test('initial state should be AuthInitial', () {
    expect(cubit.state, isA<AuthInitial>());
  });

  group('signInWithCredentials', () {
    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoading, AuthAuthenticated] when login is successful',
      build: () {
        when(mockLoginWithCredentials(any))
            .thenAnswer((_) async => const Right(tUser));
        return cubit;
      },
      act: (cubit) =>
          cubit.signInWithCredentials('test@example.com', 'password'),
      expect: () => [
        isA<AuthLoading>(),
        isA<AuthAuthenticated>(),
      ],
      verify: (_) {
        verify(mockLoginWithCredentials(any)).called(1);
      },
    );

    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoading, AuthError] when login fails',
      build: () {
        when(mockLoginWithCredentials(any))
            .thenAnswer((_) async => const Left(InvalidCredentialsFailure()));
        return cubit;
      },
      act: (cubit) => cubit.signInWithCredentials('test@example.com', 'wrong'),
      expect: () => [
        isA<AuthLoading>(),
        isA<AuthError>(),
      ],
    );
  });

  group('signInWithGoogle', () {
    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoading, AuthAuthenticated] when Google login is successful',
      build: () {
        when(mockLoginWithGoogle(any))
            .thenAnswer((_) async => const Right(tUser));
        return cubit;
      },
      act: (cubit) => cubit.signInWithGoogle(),
      expect: () => [
        isA<AuthLoading>(),
        isA<AuthAuthenticated>(),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoading, AuthUnauthenticated] when Google login is cancelled',
      build: () {
        when(mockLoginWithGoogle(any))
            .thenAnswer((_) async => const Left(CancelledFailure()));
        return cubit;
      },
      act: (cubit) => cubit.signInWithGoogle(),
      expect: () => [
        isA<AuthLoading>(),
        isA<AuthUnauthenticated>(),
      ],
    );
  });

  group('signOut', () {
    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoading, AuthUnauthenticated] when logout is successful',
      build: () {
        when(mockLogout(any)).thenAnswer((_) async => const Right(null));
        return cubit;
      },
      act: (cubit) => cubit.signOut(),
      expect: () => [
        isA<AuthLoading>(),
        isA<AuthUnauthenticated>(),
      ],
    );
  });

  group('checkAuthStatus', () {
    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoading, AuthAuthenticated] when user is cached',
      build: () {
        when(mockGetCurrentUser(const NoParams()))
            .thenAnswer((_) async => const Right(tUser));
        return cubit;
      },
      act: (cubit) => cubit.checkAuthStatus(),
      expect: () => [
        isA<AuthLoading>(),
        isA<AuthAuthenticated>(),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoading, AuthUnauthenticated] when no user is cached',
      build: () {
        when(mockGetCurrentUser(const NoParams()))
            .thenAnswer((_) async => const Right(null));
        return cubit;
      },
      act: (cubit) => cubit.checkAuthStatus(),
      expect: () => [
        isA<AuthLoading>(),
        isA<AuthUnauthenticated>(),
      ],
    );
  });
}
