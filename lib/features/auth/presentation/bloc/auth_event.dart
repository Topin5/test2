import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable{
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class LoginAuthEvent extends AuthEvent{
  final String email;
  final String password;

  const LoginAuthEvent({
    required this.email,
    required this.password
  });

  @override
  List<Object?> get props => [email, password];
}

class LogoutAuthEvent extends AuthEvent{
  const LogoutAuthEvent();
}

class CheckAuthStatusEvent extends AuthEvent{
  const CheckAuthStatusEvent();
}