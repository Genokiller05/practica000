import 'package:counterapp/features/counter/domain/entities/counter_entity.dart';
import 'package:counterapp/features/counter/domain/repositories/counter_repository.dart';

// Esta es una implementación de ejemplo que guarda el valor en memoria.
// En una app real, aquí llamarías a una base de datos local (SharedPreferences, Hive) o a una API.
class CounterRepositoryImpl implements CounterRepository {
  int _currentValue = 0;

  @override
  Future<CounterEntity> getCounterValue() async {
    return CounterEntity(value: _currentValue);
  }

  @override
  Future<CounterEntity> incrementCounter() async {
    _currentValue++;
    return CounterEntity(value: _currentValue);
  }

  @override
  Future<CounterEntity> decrementCounter() async {
    _currentValue--;
    return CounterEntity(value: _currentValue);
  }

  @override
  Future<CounterEntity> resetCounter() async {
    _currentValue = 0;
    return CounterEntity(value: _currentValue);
  }
}
