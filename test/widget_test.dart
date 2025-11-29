// This is a basic Flutter widget test.
//
// Tests for the login page UI components.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:tienda_agence/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:tienda_agence/features/auth/presentation/pages/login_page.dart';

import 'widget_test.mocks.dart';

@GenerateMocks([AuthCubit])
void main() {
  late MockAuthCubit mockAuthCubit;

  setUp(() {
    mockAuthCubit = MockAuthCubit();
    // Default stub for state
    when(mockAuthCubit.state).thenReturn(AuthInitial());
    when(mockAuthCubit.stream).thenAnswer((_) => Stream.value(AuthInitial()));
    when(mockAuthCubit.close()).thenAnswer((_) async {});
  });

  Widget createWidgetUnderTest() {
    return MaterialApp(
      home: BlocProvider<AuthCubit>.value(
        value: mockAuthCubit,
        child: const LoginPage(),
      ),
    );
  }

  group('LoginPage Widget Tests', () {
    testWidgets('should display login form with email and password fields',
        (WidgetTester tester) async {
      // Arrange & Act
      await tester.pumpWidget(createWidgetUnderTest());

      // Assert
      expect(find.byType(TextFormField), findsNWidgets(2));
      expect(find.text('Email o usuario'), findsOneWidget);
      expect(find.text('Contraseña'), findsOneWidget);
    });

    testWidgets('should display login button', (WidgetTester tester) async {
      // Arrange & Act
      await tester.pumpWidget(createWidgetUnderTest());

      // Assert
      expect(find.text('Iniciar sesión'), findsOneWidget);
    });

    testWidgets('should display social login section',
        (WidgetTester tester) async {
      // Arrange & Act
      await tester.pumpWidget(createWidgetUnderTest());

      // Assert
      expect(find.text('O continúa con'), findsOneWidget);
    });

    testWidgets('should show loading indicator when state is AuthLoading',
        (WidgetTester tester) async {
      // Arrange
      when(mockAuthCubit.state).thenReturn(AuthLoading());
      when(mockAuthCubit.stream).thenAnswer((_) => Stream.value(AuthLoading()));

      // Act
      await tester.pumpWidget(createWidgetUnderTest());

      // Assert
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('should display app branding', (WidgetTester tester) async {
      // Arrange & Act
      await tester.pumpWidget(createWidgetUnderTest());

      // Assert
      expect(find.text('Tienda Agence'), findsOneWidget);
      expect(find.text('Inicia sesión para continuar'), findsOneWidget);
    });
  });
}
