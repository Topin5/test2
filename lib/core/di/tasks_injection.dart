import 'package:get_it/get_it.dart';
import 'package:test2/features/tasks/data/datasourse/tasks_local_datasource.dart';
import 'package:test2/features/tasks/data/datasourse/tasks_remote_datasource.dart';
import 'package:test2/features/tasks/data/repo/tasks_repository_impl.dart';
import 'package:test2/features/tasks/domain/repository/tasksrepository.dart';
import 'package:test2/features/tasks/domain/usecase/gettasksusecase.dart';
import 'package:test2/features/tasks/domain/usecase/tog_task_usecase_status.dart';
import 'package:test2/features/tasks/presentation/bloc/tasks_bloc.dart';

Future<void> initTasksDependencies(GetIt sl)async{

  sl.registerFactory(()=> TasksBloc(getTasksUsecase: sl(), togTaskUsecaseStatus: sl()));

  sl.registerLazySingleton(()=> GetTasksUsecase(sl()));
  sl.registerLazySingleton(()=> TogTaskUsecaseStatus(sl()));

  sl.registerLazySingleton<TasksRepository>(()=> TasksRepositoryImpl(
    localDatasource: sl(), 
    networkInfo: sl(), 
    remoteDatasource: sl())
  );

  sl.registerLazySingleton<TasksRemoteDatasource>(()=> TasksRemoteDatasourceImpl(sl()));
  sl.registerLazySingleton<TasksLocalDatasource>(()=> TasksLocalDatasourceImpl());
}