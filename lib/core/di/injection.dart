import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:test2/core/di/auth_injection.dart';
import 'package:test2/core/di/tasks_injection.dart';
import 'package:test2/core/network/api_client.dart';
import 'package:test2/core/network/network_info.dart';

final sl = GetIt.instance;

Future<void> initDependencies()async{
  
  sl.registerLazySingleton<Dio>(()=> Dio());
  sl.registerLazySingleton<ApiClient>(()=> ApiClient(sl()));
  sl.registerLazySingleton<Connectivity>(()=> Connectivity());
  sl.registerLazySingleton<NetworkInfo>(()=> NetworkInfoImpl(sl()));
  sl.registerLazySingleton<FlutterSecureStorage>(()=> const FlutterSecureStorage());

  await initTasksDependencies(sl);
  await initAuhtDependencies(sl);
}