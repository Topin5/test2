import 'package:equatable/equatable.dart';
import 'package:test2/core/error/failure.dart';

abstract class BaseState<T> extends Equatable {
  const BaseState();

  @override
  List<Object?> get props => [];
}

class InitialState<T> extends BaseState<T>{
  const InitialState();
}

class LoadingState<T> extends BaseState<T>{
  final T? previosData;
  const LoadingState({this.previosData});
  
  @override
  List<Object?> get props =>[previosData];

}

class LoadedState<T> extends BaseState<T>{
  final T data;
  const LoadedState(this.data);
  
  @override
  List<Object?> get props => [data];
}

class ErrorState<T> extends BaseState<T>{
  final Failure failure;
  final T? previosData;
  const ErrorState(this.failure,{this.previosData});

  @override
  List<Object?> get props => [failure, previosData];
} 

class UnAuthState<T> extends BaseState<T>{
  const UnAuthState();
}