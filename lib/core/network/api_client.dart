import 'package:dio/dio.dart';

class ApiClient {
  final Dio dio;

  ApiClient(this.dio){

  dio.options.baseUrl = 'https://jsonplaceholder.typicode.com';
  dio.options.connectTimeout = const Duration(seconds: 5);
  dio.options.receiveTimeout = const Duration(seconds: 5);
  }

  Future<Response> get (String path, {Map<String, dynamic>? queryParamet}){
    return dio.get(path, queryParameters: queryParamet);
  }
}