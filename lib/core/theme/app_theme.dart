import 'package:counterapp/core/theme/button_styles.dart';
import 'package:flutter/material.dart';

/// Define el tema principal de la aplicación.
final ThemeData appTheme = ThemeData(
  // 1. Habilita Material Design 3
  useMaterial3: true,

  // 2. Define el esquema de color basado en un color semilla (seed color)
  colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.green, // Tonalidad principal de MD3
  ),

  // 3. Integra los temas de componentes específicos
  floatingActionButtonTheme: AppButtonStyles.floatingActionButtonTheme,
  iconButtonTheme: AppButtonStyles.iconButtonTheme,

  // Opcional: puedes definir estilos de texto globales aquí también
  // textTheme: const TextTheme(
  //   bodyMedium: TextStyle(fontFamily: 'Roboto'),
  // ),
);
