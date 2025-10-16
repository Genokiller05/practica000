import 'package:bloc/bloc.dart';
import 'package:counterapp/features/counter/domain/usecases/decrement_counter.dart';
import 'package:counterapp/features/counter/domain/usecases/get_counter.dart';
import 'package:counterapp/features/counter/domain/usecases/increment_counter.dart';
import 'package:counterapp/features/counter/domain/usecases/reset_counter.dart';
import 'package:counterapp/features/counter/presentation/cubit/counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  final GetCounter getCounter;
  final IncrementCounter incrementCounter;
  final DecrementCounter decrementCounter;
  final ResetCounter resetCounter;

  CounterCubit({
    required this.getCounter,
    required this.incrementCounter,
    required this.decrementCounter,
    required this.resetCounter,
  }) : super(const CounterState());

  Future<void> get() async {
    final result = await getCounter();
    emit(CounterState(value: result.value));
  }

  Future<void> increment() async {
    final result = await incrementCounter();
    emit(CounterState(value: result.value));
  }

  Future<void> decrement() async {
    final result = await decrementCounter();
    emit(CounterState(value: result.value));
  }

  Future<void> reset() async {
    final result = await resetCounter();
    emit(CounterState(value: result.value));
  }
}
