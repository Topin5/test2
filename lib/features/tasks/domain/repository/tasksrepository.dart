import 'package:dartz/dartz.dart';
import 'package:test2/core/error/failure.dart';
import 'package:test2/features/tasks/domain/entities/tasks.entities.dart';

abstract class TasksRepository {
  Future<Either<Failure, List<TasksEntities>>> getAllTasks();
  Future<Either<Failure, TasksEntities>> togTasksStatus({
    required int taskId,
    required bool completed
  });
}