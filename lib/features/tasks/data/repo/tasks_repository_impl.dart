import 'package:dartz/dartz.dart';
import 'package:test2/core/error/exceptions.dart';
import 'package:test2/core/error/failure.dart';
import 'package:test2/core/network/network_info.dart';
import 'package:test2/features/tasks/data/datasourse/tasks_local_datasource.dart';
import 'package:test2/features/tasks/data/datasourse/tasks_remote_datasource.dart';
import 'package:test2/features/tasks/domain/entities/tasks.entities.dart';
import 'package:test2/features/tasks/domain/repository/tasksrepository.dart';

class TasksRepositoryImpl implements TasksRepository{
 final TasksRemoteDatasource remoteDatasource;
 final TasksLocalDatasource localDatasource;
 final NetworkInfo networkInfo;

 TasksRepositoryImpl({
  required this.localDatasource,
  required this.networkInfo,
  required this.remoteDatasource
 });

  @override
  Future<Either<Failure, List<TasksEntities>>> getAllTasks()async {
    final cashed = localDatasource.getChashedTasks();
    if(cashed !=null){
      return Right(cashed);
    }
    if(!await networkInfo.isConnected){
      return const Left(NetworkFailure());
    }

    try{
      final tasks = await remoteDatasource.getAllTasks();
      localDatasource.cashTasks(tasks);
      return Right(tasks);
    }on ServerException catch (e){
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, TasksEntities>> togTasksStatus({
    required int taskId, 
    required bool completed})async {
    try{
      final updatedTasks = localDatasource.togTasksStatus(
        taskId: taskId, 
        completed: completed);
        return Right(updatedTasks);
    }on CashException catch (e){
      return Left(CashFailure(e.message));
    }
  }
}



