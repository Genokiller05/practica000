import 'package:counterapp/features/counter/presentation/cubit/cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Un `IconButton` que reinicia el estado del contador.
class CounterResetAction extends StatelessWidget {
  const CounterResetAction({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.refresh),
      // Tooltip para accesibilidad
      tooltip: 'Reset Counter',
      // Llama al método `reset` del Cubit disponible en el contexto.
      onPressed: () => context.read<CounterCubit>().reset(),
    );
  }
}
