import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'features/products/presentation/cubit/products_cubit.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/products/presentation/pages/products_page.dart';
import 'features/product_detail/presentation/pages/product_detail_page.dart';
import 'features/profile/presentation/pages/profile_page.dart';
import 'features/my_products/presentation/pages/my_products_page.dart';
import 'features/settings/presentation/pages/settings_page.dart';
import 'core/theme/app_theme.dart';
import 'injection_container.dart' as di;

/// Global navigator key usado para la navegación desde cualquier parte de la app
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<AuthCubit>()..checkAuthStatus()),
        BlocProvider(create: (_) => di.sl<ProductsCubit>()..loadInitial()),
      ],
      child: MaterialApp(
        navigatorKey: navigatorKey,
        title: 'Tienda Agence',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        initialRoute: '/',
        routes: {
          '/': (_) => const LoginPage(),
          '/products': (_) => const ProductsPage(),
          '/detail': (_) => const ProductDetailPage(),
          '/profile': (_) => const ProfilePage(),
          '/my-products': (_) => const MyProductsPage(),
          '/settings': (_) => const SettingsPage(),
        },
      ),
    );
  }
}
