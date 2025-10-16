import 'package:flutter/material.dart';

/// Un widget de botón de acción flotante personalizado y reutilizable.
/// Encapsula el estilo y la configuración de un `FloatingActionButton`.
class CounterActionButton extends StatelessWidget {
  /// La forma del botón. Por defecto es `StadiumBorder` para un aspecto de píldora.
  final ShapeBorder shape;

  /// El ícono que se mostrará dentro del botón.
  final IconData icon;

  /// La función que se ejecuta al presionar el botón. Si es nulo, el botón se deshabilita.
  final VoidCallback? onPressed;

  /// Controla la retroalimentación háptica y sonora del botón.
  /// Se mapea internamente a la propiedad `enableFeedback` del FAB.
  final bool enabledFeedBack;

  const CounterActionButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.shape = const StadiumBorder(),
    this.enabledFeedBack = true,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: shape,
      onPressed: onPressed,
      // Mapeo de nuestra propiedad `enabledFeedBack` a la propiedad del framework `enableFeedback`.
      enableFeedback: enabledFeedBack,
      child: Icon(icon),
    );
  }
}
