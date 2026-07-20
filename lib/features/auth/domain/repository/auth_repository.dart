import 'package:dartz/dartz.dart';
import 'package:test2/core/error/failure.dart';
import 'package:test2/features/auth/domain/entity/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, void>> logout();

  Future<Either<Failure, bool>> isLogedIn();
}