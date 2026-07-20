import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class ServerFailure extends Failure{
  const ServerFailure([super.message = 'ошибка сервера произошло']);
}

class CashFailure extends Failure{
  const CashFailure([super.message = 'ошибка кэша']);
}

class NetworkFailure extends Failure{
  const NetworkFailure([super.message = 'нет интернета соединение']);
}

class AuthFailure extends Failure{
  const AuthFailure([super.message = 'неверный пароль или email']);
}