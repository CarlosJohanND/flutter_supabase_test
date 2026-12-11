import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Colores principales
  static const Color primary = Color.fromARGB(255, 64, 120, 241);

  static const Color secondary = Color.fromARGB(255, 36, 212, 139);
  static const Color tertiary = Color.fromARGB(255, 18, 73, 145);

  // Colores principales Modo Oscuro

  // Fondos
  static const Color lightBackground = Color(0xFFF1FFFE);
  static const Color darkBackground = Color(0xFF121826);

  // Estados generales
  static const Color error = Color(0xFFDC2626);

  // Colores de contraste
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // Estados de los nodos del árbol
  static const Color treeNoPoints = Color(0xFF777E89);
  static const Color treeCompleted = Color(0xFF23834A);
  static const Color treeFailed = Color(0xFFB93E42);

  // Color de contenedores
  static const Color lightSurfaceContainer = Color(0xFFE8EDF2);
  static const Color darkSurfaceContainer = Color(0xFF252B36);
}
