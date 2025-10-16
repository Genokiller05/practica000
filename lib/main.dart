import 'package:counterapp/core/theme/theme.dart';
import 'package:counterapp/features/counter/presentation/cubit/cubit.dart';
import 'package:counterapp/features/counter/presentation/pages/counter_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:counterapp/injection_container.dart' as di;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: BlocProvider(
        create: (_) => di.sl<CounterCubit>()..get(),
        child: const CounterPage(),
      ),
    );
  }
}
