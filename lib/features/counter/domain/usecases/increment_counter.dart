import 'package:counterapp/features/counter/domain/entities/counter_entity.dart';
import 'package:counterapp/features/counter/domain/repositories/counter_repository.dart';

class IncrementCounter {
  final CounterRepository repository;

  IncrementCounter(this.repository);

  Future<CounterEntity> call() async {
    return await repository.incrementCounter();
  }
}
