import 'package:connectivity_plus/connectivity_plus.dart';

abstract class NetworkInfo {
  Future<bool> get isConnected;
}

class NetworkInfoImpl implements NetworkInfo{
  final Connectivity conectivity;
  NetworkInfoImpl(this.conectivity);

  @override 
  Future<bool> get isConnected async{
    final result = await conectivity.checkConnectivity();
    return result != ConnectivityResult.none;
  }
}