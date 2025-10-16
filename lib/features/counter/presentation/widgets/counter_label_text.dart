import 'package:counterapp/core/theme/theme.dart';
import 'package:counterapp/features/counter/presentation/cubit/cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Un `Text` que muestra una etiqueta singular o plural basada en el valor del contador.
class CounterLabelText extends StatelessWidget {
  const CounterLabelText({super.key});

  @override
  Widget build(BuildContext context) {
    final int value = context.select((CounterCubit cubit) => cubit.state.value);

    // Lógica para determinar la etiqueta correcta.
    final String label = (value == 1 || value == -1) ? 'click...' : 'clicks...';

    return Text(
      label,
      style: AppTextStyles.counterLabel,
    );
  }
}
