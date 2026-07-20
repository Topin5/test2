import 'package:get_it/get_it.dart';
import 'package:test2/features/auth/data/datasource/auth_local_datasource.dart';
import 'package:test2/features/auth/data/repository/auth_repository.dart';
import 'package:test2/features/auth/domain/repository/auth_repository.dart';
import 'package:test2/features/auth/domain/usecase/check_auth_usecase.dart';
import 'package:test2/features/auth/domain/usecase/login_usecase.dart';
import 'package:test2/features/auth/domain/usecase/logout_usecase.dart';
import 'package:test2/features/auth/presentation/bloc/auth_bloc.dart';

Future<void> initAuhtDependencies(GetIt sl)async {
  sl.registerLazySingleton(()=> AuthBloc(
    checkAuthUsecase: sl(), 
    loginUsecase: sl(), 
    logoutUsecase: sl()));

  sl.registerLazySingleton(()=> LoginUsecase(sl()));
  sl.registerLazySingleton(()=> LogoutUsecase(sl()));
  sl.registerLazySingleton(()=> CheckAuthUsecase(sl()));

  sl.registerLazySingleton<AuthLocalDatasource>(()=>
  AuthLocalDatasourceImpl(sl()));  

  sl.registerLazySingleton<AuthRepository>(()=> AuthRepositoryImpl(sl()));
}