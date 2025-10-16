import 'package:counterapp/features/counter/presentation/cubit/cubit.dart';
import 'package:counterapp/features/counter/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// La pantalla principal que ensambla todos los widgets del contador.
class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: _CounterAppBar(),
      body: _CounterBody(),
      // Usamos el `floatingActionButton` para colocar nuestro grupo de botones.
      floatingActionButton: _ActionButtons(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

/// AppBar privada para la página del contador (ahora sin acciones).
class _CounterAppBar extends StatelessWidget implements PreferredSizeWidget {
  const _CounterAppBar();

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: const Text('Clean Counter'),
      // El botón de reset se ha movido a la parte inferior.
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

/// Body privado para la página del contador (sin cambios).
class _CounterBody extends StatelessWidget {
  const _CounterBody();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CounterValueText(),
          SizedBox(height: 8),
          CounterLabelText(),
        ],
      ),
    );
  }
}

/// Widget privado que contiene la fila de botones de acción.
class _ActionButtons extends StatelessWidget {
  const _ActionButtons();

  @override
  Widget build(BuildContext context) {
    // Obtenemos el valor actual para deshabilitar el botón de decremento si es 0.
    final int value = context.select((CounterCubit cubit) => cubit.state.value);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Botón de Decrementar
        CounterActionButton(
          icon: Icons.remove,
          // Se deshabilita si el valor es 0 (onPressed: null).
          onPressed: value > 0 ? () => context.read<CounterCubit>().decrement() : null,
        ),
        const SizedBox(width: 16),
        // Botón de Reiniciar
        CounterActionButton(
          icon: Icons.refresh,
          onPressed: () => context.read<CounterCubit>().reset(),
        ),
        const SizedBox(width: 16),
        // Botón de Incrementar
        CounterActionButton(
          icon: Icons.add,
          onPressed: () => context.read<CounterCubit>().increment(),
        ),
      ],
    );
  }
}