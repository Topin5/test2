class ServerException implements Exception{
  final String message;
  ServerException([this.message = 'ошибка сервара произошло']);
}

class CashException implements Exception{
  final String message;
  CashException([this.message = 'ошибка кэша']);
}

class NetworkException implements Exception{
  final String message;
  NetworkException([this.message = 'ошибка, нет инета']);
}

class AuthException implements Exception{
  final String message;
  AuthException([this.message = 'ошибак регистрации']);
}