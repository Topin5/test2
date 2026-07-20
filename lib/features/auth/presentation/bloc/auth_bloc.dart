import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test2/core/base/base_bloc.dart';
import 'package:test2/core/base/base_state.dart';
import 'package:test2/features/auth/domain/entity/user_entity.dart';
import 'package:test2/features/auth/domain/usecase/check_auth_usecase.dart';
import 'package:test2/features/auth/domain/usecase/login_usecase.dart';
import 'package:test2/features/auth/domain/usecase/logout_usecase.dart';
import 'package:test2/features/auth/presentation/bloc/auth_event.dart';

class AuthBloc extends BaseBloc<AuthEvent, UserEntity?>{
  final LoginUsecase loginUsecase;
  final LogoutUsecase logoutUsecase;
  final CheckAuthUsecase checkAuthUsecase;

  AuthBloc({
    required this.checkAuthUsecase,
    required this.loginUsecase,
    required this.logoutUsecase
  }){
    on<LoginAuthEvent>(_onLoginAuth);
    on<LogoutAuthEvent>(_onLogoutAuth);
    on<CheckAuthStatusEvent>(_onCheckAuth);
  }

  Future<void> _onLoginAuth(
    LoginAuthEvent event,
    Emitter<BaseState<UserEntity?>> emit
  )async{
    await (const LoadingState());
    final result = await loginUsecase(
      LoginParams(email: event.email, password: event.password)
    );
    result.fold(
      (failure) => emit(ErrorState(failure)),
      (user) => emit(LoadedState(user))
    );
  }

  Future<void> _onLogoutAuth(
    LogoutAuthEvent event,
    Emitter<BaseState<UserEntity?>> emit
  )async{
    emit(const LoadingState());
    final result = await logoutUsecase();
    result.fold(
      (failure)=> emit(ErrorState(failure)),
      (_)=> emit(const UnAuthState())
    );
  }

  Future<void> _onCheckAuth(
    CheckAuthStatusEvent event,
    Emitter<BaseState<UserEntity?>>emit
  )async{
    emit(const LoadingState());
    final result = await checkAuthUsecase();
    result.fold(
      (failure) => emit(ErrorState(failure)),
      (isLoggedIn){
        if(isLoggedIn){
          emit(const LoadedState(null));
        }else{
          emit(const UnAuthState());
        }
      }
    );
  }
}