import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/core/task_failure.dart';
import 'package:taskflow/features/tasks/domain/task.dart';
import 'package:taskflow/features/tasks/presentation/tasks_view_model.dart';

import 'fake_task_repository.dart';

void main() {
  test('lista vacía después de cargar cero tareas', () async {
    final model = TasksViewModel(FakeTaskRepository([]));

    await model.loadTasks();

    expect(model.isEmpty, isTrue);
    expect(model.errorMessage, isNull);
  });

  test('muestra el mensaje cuando falla la carga', () async {
    final model = TasksViewModel(FailingFakeTaskRepository());

    await model.loadTasks();

    expect(model.errorMessage, 'Error de prueba');
  });
}

class FailingFakeTaskRepository extends FakeTaskRepository {
  FailingFakeTaskRepository() : super([]);

  @override
  Future<List<Task>> getTasks() async {
    throw const TaskFailure('Error de prueba');
  }
}
