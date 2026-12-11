import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  // Almacenamiento de preferencias
  final SharedPreferencesAsync _preferences = SharedPreferencesAsync();

  static const String _themeKey = 'theme_mode';

  // Cargar tema guardado
  Future<ThemeMode> loadThemeMode() async {
    try {
      final storedTheme = await _preferences.getString(_themeKey);

      if (storedTheme == ThemeMode.dark.name) {
        return ThemeMode.dark;
      }

      return ThemeMode.light;
    } catch (error) {
      debugPrint('Error al cargar el tema: $error');
      return ThemeMode.light;
    }
  }

  // Guardar tema seleccionado
  Future<void> saveThemeMode(ThemeMode mode) async {
    try {
      await _preferences.setString(_themeKey, mode.name);
    } catch (error) {
      debugPrint('Error al guardar el tema: $error');
    }
  }
}
