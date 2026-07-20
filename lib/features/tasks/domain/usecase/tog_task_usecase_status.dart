import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:test2/core/error/failure.dart';
import 'package:test2/features/tasks/domain/entities/tasks.entities.dart';
import 'package:test2/features/tasks/domain/repository/tasksrepository.dart';

class TogTaskUsecaseStatusParms extends Equatable{
  final int taskId;
  final bool completed;

  const TogTaskUsecaseStatusParms({
    required this.taskId,
    required this.completed
  });

  @override
  List<Object?> get props => [taskId, completed];

}

class TogTaskUsecaseStatus {
  final TasksRepository repository;
  TogTaskUsecaseStatus(this.repository);

  Future<Either<Failure, TasksEntities>> call(TogTaskUsecaseStatusParms params){
    return repository.togTasksStatus(
      taskId: params.taskId, 
      completed: params.completed);
  }
}