import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/task_repository.dart';
import '../../domain/task_model.dart';



abstract class TaskState {}
class TaskLoading extends TaskState {}
class TaskLoaded extends TaskState {
  final List<TaskModel> tasks;
  TaskLoaded(this.tasks);
}

class TaskCubit extends Cubit<TaskState> {
  final TaskRepository repo;
  StreamSubscription? _sub;

  TaskCubit(this.repo) : super(TaskLoading());

  void loadTasks() {
    _sub?.cancel();
    _sub = repo.getTasks().listen((tasks) {
      emit(TaskLoaded(tasks));
    });
  }

  Future<void> addTask(TaskModel task) => repo.addTask(task);
  Future<void> updateTask(TaskModel task) => repo.updateTask(task);
  Future<void> deleteTask(String id) => repo.deleteTask(id);

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
