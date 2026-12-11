import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'config/themes/app_theme.dart';
import 'providers/theme_provider.dart';

class App extends StatelessWidget {
  final ThemeProvider themeProvider;
  final GoRouter router;

  const App({super.key, required this.themeProvider, required this.router});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeProvider,
      builder: (context, child) {
        return MaterialApp.router(
          title: 'Prueba Flutter Supabase',
          debugShowCheckedModeBanner: false,

          // Navegación
          routerConfig: router,

          // Temas
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeProvider.themeMode,
        );
      },
    );
  }
}
