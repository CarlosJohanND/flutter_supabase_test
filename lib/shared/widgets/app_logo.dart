import 'package:flutter/material.dart';

// Logo oficial de la aplicación
class AppLogo extends StatelessWidget {
  // Tamaño del logo
  final double size;

  // Constructor
  const AppLogo({super.key, this.size = 80});

  // Componente visual
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logo.png',

      width: size,
      height: size,

      fit: BoxFit.contain,

      semanticLabel: 'Logo de Árbol Matemático',
    );
  }
}
