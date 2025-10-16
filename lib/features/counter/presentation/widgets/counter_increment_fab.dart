import 'package:counterapp/features/counter/presentation/cubit/cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Un `FloatingActionButton` que incrementa el estado del contador.
class CounterIncrementFab extends StatelessWidget {
  const CounterIncrementFab({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      child: const Icon(Icons.add),
      tooltip: 'Increment',
      onPressed: () => context.read<CounterCubit>().increment(),
    );
  }
}
