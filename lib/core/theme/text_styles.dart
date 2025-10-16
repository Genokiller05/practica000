import 'package:flutter/material.dart';

/// Contiene los estilos de texto reutilizables de la aplicación.
class AppTextStyles {
  /// Estilo para el número grande del contador.
  static const TextStyle counterNumber = TextStyle(
    fontSize: 48,
    fontWeight: FontWeight.w600, // seminegrita
  );

  /// Estilo para etiquetas o texto secundario, coherente con Material 3.
  static const TextStyle counterLabel = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: Colors.black54,
  );
}
