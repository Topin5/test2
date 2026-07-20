import 'package:test2/core/error/exceptions.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
abstract class AuthLocalDatasource {
  Future<void> login({required String email, required String password});
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> deleteToken();
}

class AuthLocalDatasourceImpl implements AuthLocalDatasource{
  final FlutterSecureStorage secureStorage;

  static const String _tokenKey = 'Acces Token';

  static const String _fakeEmail = 'student@gmail.com';
  static const String _fakePassword = '88888888';
  static const String _fakeToken = 'rejoiregirej345#@@4jgr&&%';

  AuthLocalDatasourceImpl (this.secureStorage);
  
  @override
  Future<void> deleteToken()async {
    await secureStorage.delete(key: _tokenKey);
  }
  
  @override
  Future<String?> getToken()async {
    return secureStorage.read(key: _tokenKey);
  }
  
  @override
  Future<void> login({required String email, required String password})async {
    if(email.trim().toLowerCase() != _fakeEmail || password != _fakePassword){
      throw AuthException('не верный пароль или email');
    }
    await saveToken(_fakeToken);
  }
  
  @override
  Future<void> saveToken(String token) async{
    await secureStorage.write(key: _tokenKey, value: token);
  }
}