import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_supabase_test/model/product.dart';
import 'package:flutter_supabase_test/presentation/footer/widgets/app_footer.dart';
import 'package:flutter_supabase_test/presentation/login/screens/login_screen.dart';
import 'package:flutter_supabase_test/presentation/product_form/screens/products_screen.dart';
import 'package:flutter_supabase_test/presentation/products/screens/product_form_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../providers/theme_provider.dart';

// Escuchar cambios en la autenticación
class AuthRefreshNotifier extends ChangeNotifier {
  AuthRefreshNotifier() {
    _subscription = Supabase.instance.client.auth.onAuthStateChange.listen(
      (_) => notifyListeners(),
    );
  }

  late final StreamSubscription<AuthState> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

GoRouter createAppRouter(ThemeProvider themeProvider) {
  final authRefreshNotifier = AuthRefreshNotifier();

  return GoRouter(
    initialLocation: '/',
    refreshListenable: authRefreshNotifier,

    // Protección de rutas
    redirect: (context, state) {
      final isAuthenticated =
          Supabase.instance.client.auth.currentSession != null;

      final isLoginRoute = state.matchedLocation == '/login';

      if (!isAuthenticated && !isLoginRoute) {
        return '/login';
      }

      if (isAuthenticated && isLoginRoute) {
        return '/';
      }

      return null;
    },

    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return Column(
            children: [
              Expanded(child: child),
              AppFooter(themeProvider: themeProvider),
            ],
          );
        },
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) {
              return const ProductsScreen();
            },
          ),
          GoRoute(
            path: '/product-form',
            builder: (context, state) {
              final product = state.extra as Product?;

              return ProductFormScreen(product: product);
            },
          ),
          GoRoute(
            path: '/login',
            builder: (context, state) {
              return const LoginScreen();
            },
          ),
        ],
      ),
    ],
  );
}
