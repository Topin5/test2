import 'package:dartz/dartz.dart';
import 'package:test2/core/error/failure.dart';
import 'package:test2/features/tasks/domain/entities/tasks.entities.dart';
import 'package:test2/features/tasks/domain/repository/tasksrepository.dart';

 class GetTasksUsecase {
  final TasksRepository reposi;
  GetTasksUsecase(this.reposi);
  Future<Either<Failure, List<TasksEntities>>> call(){
    return reposi.getAllTasks();
  }
}