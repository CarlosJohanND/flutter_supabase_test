import 'package:flutter/material.dart';

import '../services/settings_storage.dart';

class ThemeProvider extends ChangeNotifier {
  // Almacenamiento de preferencias
  final SettingsStorage _storage = SettingsStorage();

  // Tema inicial
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  // Cargar preferencia guardada
  Future<void> load() async {
    _themeMode = await _storage.loadThemeMode();
    notifyListeners();
  }

  // Cambiar tema
  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;

    _themeMode = mode;
    notifyListeners();

    await _storage.saveThemeMode(_themeMode);
  }

  // Alternar entre modo claro y oscuro
  Future<void> toggleTheme() async {
    final newMode = _themeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;

    await setThemeMode(newMode);
  }
}
