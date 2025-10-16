import 'package:counterapp/features/counter/data/repositories/counter_repository_impl.dart';
import 'package:counterapp/features/counter/domain/repositories/counter_repository.dart';
import 'package:counterapp/features/counter/domain/usecases/decrement_counter.dart';
import 'package:counterapp/features/counter/domain/usecases/get_counter.dart';
import 'package:counterapp/features/counter/domain/usecases/increment_counter.dart';
import 'package:counterapp/features/counter/domain/usecases/reset_counter.dart';
import 'package:counterapp/features/counter/presentation/cubit/counter_cubit.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

void init() {
  // Cubit
  sl.registerFactory(
    () => CounterCubit(
      getCounter: sl(),
      incrementCounter: sl(),
      decrementCounter: sl(),
      resetCounter: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetCounter(sl()));
  sl.registerLazySingleton(() => IncrementCounter(sl()));
  sl.registerLazySingleton(() => DecrementCounter(sl()));
  sl.registerLazySingleton(() => ResetCounter(sl()));

  // Repository
  sl.registerLazySingleton<CounterRepository>(() => CounterRepositoryImpl());
}
