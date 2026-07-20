import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test2/core/base/base_state.dart';

abstract class BaseBloc<Event, T> extends Bloc<Event, BaseState<T>> {
  BaseBloc():super(InitialState<T>());
}