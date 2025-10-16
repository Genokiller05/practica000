import 'package:flutter/material.dart';

/// Contiene los temas para botones y otros componentes interactivos.
class AppButtonStyles {
  /// Tema para FloatingActionButton, alineado con Material 3.
  static const FloatingActionButtonThemeData floatingActionButtonTheme = FloatingActionButtonThemeData(
    shape: CircleBorder(), // Forma circular por defecto en MD3
  );

  /// Tema para IconButton.
  static const IconButtonThemeData iconButtonTheme = IconButtonThemeData(
    style: ButtonStyle(
      // Ejemplo: se puede definir un color de splash específico si se desea
      // overlayColor: MaterialStateProperty.all(Colors.transparent),
    ),
  );
}
