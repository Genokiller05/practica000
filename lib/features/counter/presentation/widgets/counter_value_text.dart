import 'package:counterapp/core/theme/theme.dart';
import 'package:counterapp/features/counter/presentation/cubit/cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Un `Text` que muestra el valor actual del contador.
/// Utiliza `context.select` para reconstruirse solo cuando el valor cambia.
class CounterValueText extends StatelessWidget {
  const CounterValueText({super.key});

  @override
  Widget build(BuildContext context) {
    // `context.select` es más eficiente que `BlocBuilder` si solo necesitas
    // una pequeña parte del estado para reconstruir el widget.
    final int value = context.select((CounterCubit cubit) => cubit.state.value);

    return Text(
      '$value',
      // Aplica el estilo de texto definido en el tema centralizado.
      style: AppTextStyles.counterNumber,
    );
  }
}
