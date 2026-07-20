import 'package:equatable/equatable.dart';
import 'package:test2/features/tasks/domain/entities/tasks.entities.dart';

const int TasksPage = 10;

class TasksData extends Equatable{
  final List<TasksEntities> tasks;
  final int currentPage;
  final int? updatingTaskId;

  const TasksData({
    required this.currentPage,
    required this.tasks,
    this.updatingTaskId
  });

  List<TasksEntities> get paginatedTasks{
    final start = currentPage * TasksPage;
    if(start >= tasks.length) return [];
    final end = (start + TasksPage).clamp(0, tasks.length);
    return tasks.sublist(start, end);
  }

  int get totalPages => (tasks.length / TasksPage).ceil();
  bool get hasNextPage => currentPage < totalPages -1;
  bool get hasPrevPage => currentPage > 0;
  bool get isEmpty => tasks.isEmpty;

  TasksData copyWith({
    List<TasksEntities>? tasks,
    int? currentPage,
    int? updatingTaskId,
    bool clearUpdatingTaskId = false,
  }){
    return TasksData(
      tasks: tasks ?? this.tasks,
      currentPage: currentPage ?? this.currentPage, 
      updatingTaskId: 
          clearUpdatingTaskId ? null : (updatingTaskId ?? this.updatingTaskId),
    );
  }
  @override
  List<Object?> get props => [tasks, currentPage, updatingTaskId];
}