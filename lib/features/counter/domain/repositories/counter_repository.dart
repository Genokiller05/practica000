import 'package:counterapp/features/counter/domain/entities/counter_entity.dart';

abstract class CounterRepository {
  Future<CounterEntity> getCounterValue();
  Future<CounterEntity> incrementCounter();
  Future<CounterEntity> decrementCounter();
  Future<CounterEntity> resetCounter();
}
