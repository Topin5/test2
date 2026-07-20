import 'package:dartz/dartz.dart';
import 'package:test2/core/error/exceptions.dart';
import 'package:test2/core/error/failure.dart';
import 'package:test2/features/auth/data/datasource/auth_local_datasource.dart';
import 'package:test2/features/auth/data/models/user_model.dart';
import 'package:test2/features/auth/domain/entity/user_entity.dart';
import 'package:test2/features/auth/domain/repository/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository{
  final AuthLocalDatasource localDatasource;
 
  AuthRepositoryImpl(this.localDatasource);

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password
  })async{
    try{
      await localDatasource.login(
        email: email, password: password);
        final token = await localDatasource.getToken();
        return Right(UserModel(email: email, token: token!));
    }on AuthException catch (e){
      return Left(AuthFailure(e.message));
    }
  }


  @override
  Future<Either<Failure, bool>> isLogedIn() async{
    try{
      final token = await localDatasource.getToken();
      return Right(token != null && token.isNotEmpty);
    }catch (e){
      return Left(CashFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async{
    try{
      await localDatasource.deleteToken();
      return const Right(null);
    }catch (e){
      return Left(CashFailure(e.toString()));
    }
  }}