import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:dartz/dartz.dart';
import 'package:tienda_agence/core/error/failures.dart';
import 'package:tienda_agence/features/auth/domain/entities/user_entity.dart';
import 'package:tienda_agence/features/auth/domain/repositories/auth_repository.dart';
import 'package:tienda_agence/features/auth/domain/usecases/login_with_credentials.dart';

import 'login_with_credentials_test.mocks.dart';

@GenerateMocks([AuthRepository])
void main() {
  late LoginWithCredentialsUseCase useCase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    useCase = LoginWithCredentialsUseCase(mockRepository);
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  const tUser = UserEntity(
    id: '1',
    name: 'Test User',
    email: tEmail,
    authProvider: AuthProvider.email,
  );

  test('should get user from repository when login is successful', () async {
    // arrange
    when(mockRepository.loginWithCredentials(
      email: anyNamed('email'),
      password: anyNamed('password'),
    )).thenAnswer((_) async => const Right(tUser));

    // act
    final result = await useCase(const LoginParams(
      email: tEmail,
      password: tPassword,
    ));

    // assert
    expect(result, const Right(tUser));
    verify(mockRepository.loginWithCredentials(
      email: tEmail,
      password: tPassword,
    ));
    verifyNoMoreInteractions(mockRepository);
  });

  test('should return failure when login fails', () async {
    // arrange
    when(mockRepository.loginWithCredentials(
      email: anyNamed('email'),
      password: anyNamed('password'),
    )).thenAnswer((_) async => const Left(InvalidCredentialsFailure()));

    // act
    final result = await useCase(const LoginParams(
      email: tEmail,
      password: tPassword,
    ));

    // assert
    expect(result, const Left(InvalidCredentialsFailure()));
    verify(mockRepository.loginWithCredentials(
      email: tEmail,
      password: tPassword,
    ));
  });

  test('should return failure when email is empty', () async {
    // arrange
    when(mockRepository.loginWithCredentials(
      email: anyNamed('email'),
      password: anyNamed('password'),
    )).thenAnswer((_) async => const Left(InvalidCredentialsFailure(
          message: 'Email y contraseña son requeridos',
        )));

    // act
    final result = await useCase(const LoginParams(
      email: '',
      password: tPassword,
    ));

    // assert
    expect(result.isLeft(), true);
  });
}
