import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/tasks_remote_datasource.dart';
import '../../data/repositories/tasks_repository_impl.dart';
import '../../domain/entities/task.dart';
import '../../../../core/network/dio_client.dart';

final dioClientProvider = Provider<DioClient>((ref) => DioClient());

final tasksRemoteDataSourceProvider = Provider<TasksRemoteDataSource>(
    (ref) => TasksRemoteDataSource(ref.read(dioClientProvider)));

final tasksRepositoryProvider = Provider<TasksRepositoryImpl>(
    (ref) => TasksRepositoryImpl(ref.read(tasksRemoteDataSourceProvider)));

class TasksNotifier extends StateNotifier<AsyncValue<List<Task>>> {
  TasksNotifier(this._tasksRepository) : super(const AsyncValue.loading()) {
    _fetchTasks();
  }

  final TasksRepositoryImpl _tasksRepository;

  Future<void> _fetchTasks() async {
    try {
      state = const AsyncValue.loading();
      final tasks = await _tasksRepository.getAllTasks();
      state = AsyncValue.data(tasks);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> createTask(String title, String body) async {
    try {
      final newTask = Task(title: title, body: body);
      final createdTask = await _tasksRepository.createTask(newTask);

      state = AsyncValue.data([
        ...state.value ?? [],
        createdTask,
      ]);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> deleteTask(int taskId) async {
    try {
      await _tasksRepository.deleteTask(taskId);
      state = AsyncValue.data(
        state.value!.where((task) => task.id != taskId).toList(),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> updateTask(Task updatedTask) async {
    try {
      final returnedTask = await _tasksRepository.updateTask(updatedTask);
      state = AsyncValue.data(
        state.value!.map((task) => task.id == returnedTask.id ? returnedTask : task).toList(),
      );
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

final tasksProvider = StateNotifierProvider<TasksNotifier, AsyncValue<List<Task>>>((ref) {
  return TasksNotifier(ref.read(tasksRepositoryProvider));
});