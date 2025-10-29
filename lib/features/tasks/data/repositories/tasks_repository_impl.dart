import '../../domain/entities/task.dart';
import '../../domain/repositories/tasks_repository.dart';
import '../datasources/tasks_remote_datasource.dart';
import '../../../../core/network/network_exceptions.dart';
import '../models/task_model.dart';

class TasksRepositoryImpl implements TasksRepository {
  final TasksRemoteDataSource _remoteDataSource;
  
  TasksRepositoryImpl(this._remoteDataSource);
  
  @override
  Future<Task> createTask(Task task) async {
    try {
      final taskModel = await _remoteDataSource.createTask(
        TaskModel(
          title: task.title,
          body: task.body,
        ),
      );
      return Task(
        id: taskModel.id,
        title: taskModel.title,
        body: taskModel.body,
      );
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to create task: $e');
    }
  }
  
  @override
  Future<Task> getTaskDetails(int taskId) async {
    try {
      final taskModel = await _remoteDataSource.getTaskDetails(taskId);
      return Task(
        id: taskModel.id,
        title: taskModel.title,
        body: taskModel.body,
      );
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to fetch task: $e');
    }
  }

  @override
  Future<List<Task>> getAllTasks() async {
    try {
      final taskModels = await _remoteDataSource.getAllTasks();
      return taskModels
          .map(
            (taskModel) => Task(
              id: taskModel.id,
              title: taskModel.title,
              body: taskModel.body,
            ),
          )
          .toList();
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to fetch tasks: $e');
    }
  }

  @override
  Future<void> deleteTask(int taskId) async {
    try {
      await _remoteDataSource.deleteTask(taskId);
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to delete task: $e');
    }
  }

  @override
  Future<Task> updateTask(Task task) async {
    try {
      final taskModel = await _remoteDataSource.updateTask(
        TaskModel(
          id: task.id,
          title: task.title,
          body: task.body,
        ),
      );
      return Task(
        id: taskModel.id,
        title: taskModel.title,
        body: taskModel.body,
      );
    } on NetworkException {
      rethrow;
    } catch (e) {
      throw NetworkException('Failed to update task: $e');
    }
  }
}