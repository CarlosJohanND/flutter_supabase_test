import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'config/router/router.dart';
import 'providers/theme_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Obtener las variables de configuración
  const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  const supabaseKey = String.fromEnvironment('SUPABASE_KEY');

  // Validar variables de conexión
  if (supabaseUrl.isEmpty || supabaseKey.isEmpty) {
    throw StateError(
      'Las variables de conexión de Supabase no están configuradas.',
    );
  }

  // Inicializar Supabase
  await Supabase.initialize(url: supabaseUrl, publishableKey: supabaseKey);

  // Cargar preferencias
  final themeProvider = ThemeProvider();
  await themeProvider.load();

  // Configurar navegación
  final router = createAppRouter(themeProvider);

  // Iniciar aplicación
  runApp(App(themeProvider: themeProvider, router: router));
}
