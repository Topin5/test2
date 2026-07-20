import 'package:dartz/dartz.dart';
import 'package:test2/core/error/failure.dart';
import 'package:test2/features/auth/domain/repository/auth_repository.dart';

class LogoutUsecase {
  final AuthRepository repository;
  LogoutUsecase(this.repository);

  Future<Either<Failure, void>> call(){
    return repository.logout();
  }
}