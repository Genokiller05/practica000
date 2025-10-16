import 'package:counterapp/features/counter/domain/entities/counter_entity.dart';
import 'package:counterapp/features/counter/domain/repositories/counter_repository.dart';

class ResetCounter {
  final CounterRepository repository;

  ResetCounter(this.repository);

  Future<CounterEntity> call() async {
    return await repository.resetCounter();
  }
}
