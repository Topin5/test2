import 'package:dartz/dartz.dart';
import 'package:test2/core/error/failure.dart';
import 'package:test2/features/auth/domain/repository/auth_repository.dart';

class CheckAuthUsecase {
  final AuthRepository repository;
  CheckAuthUsecase(this.repository);

  Future<Either<Failure, bool>> call(){
    return repository.isLogedIn();
  }
}