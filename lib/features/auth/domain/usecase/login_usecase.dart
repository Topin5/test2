import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:test2/core/error/failure.dart';
import 'package:test2/features/auth/domain/entity/user_entity.dart';
import 'package:test2/features/auth/domain/repository/auth_repository.dart';

class LoginParams extends Equatable {
  final String email;
  final String password;

  const LoginParams({
    required this.email,
    required this.password
  });
  
  @override
  List<Object?> get props => [email, password];
  
}

class LoginUsecase {
  final AuthRepository repository;
  LoginUsecase(this.repository);

  Future<Either<Failure, UserEntity>> call(LoginParams params){
    return repository.login(email: params.email, password: params.password);
  }
}