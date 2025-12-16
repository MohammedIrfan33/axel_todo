import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/featurs/auth/domain/usecase/get_user_use_case.dart';
import 'package:todo/featurs/auth/domain/usecase/logout_use_case.dart';
import 'package:todo/featurs/auth/domain/usecase/update_user_use_case.dart';
import '../../domain/usecase/auth_login_use_case.dart';
import '../../domain/usecase/auth_reg_use_case.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final RegisterUserUseCase registerUseCase;
  final LoginUserUseCase loginUseCase;
  final GetUserUseCase getUserUseCase;
  final UpdateUserUseCase updateUserUseCase;
  final LogoutUseCase logout;

  int _failedAttempts = 0;
  Timer? _lockTimer;

  AuthBloc(this.logout, {
    required this.registerUseCase,
    required this.loginUseCase,
    required this.getUserUseCase,
    required this.updateUserUseCase,
  }) : super(AuthInitial()) {
    on<RegisterUserEvent>(_onRegister);
    on<LoginUserEvent>(_onLogin);
    on<GetUserEvent>(_onGetUser);
    on<UpdateUserEvent>(_onUpdateUser);
    on<LogoutEvent>(_onLogout);
  }

  Future<void> _onRegister(RegisterUserEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final result = await registerUseCase(event.user);
    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (_) => emit(AuthSuccess()),
    );
  }

  Future<void> _onLogin(LoginUserEvent event, Emitter<AuthState> emit) async {
    if (_failedAttempts >= 3) {
      emit(AuthLocked(10));
      _lockTimer = Timer.periodic(Duration(seconds: 1), (timer) {
        if (timer.tick >= 30) {
          _failedAttempts = 0;
          timer.cancel();
          emit(AuthInitial());
        } else {
          emit(AuthLocked(10 - timer.tick));
        }
      });
      return;
    }

    emit(AuthLoading());
    final result = await loginUseCase(event.username, event.password);
    result.fold(
      (failure) {
        _failedAttempts++;
        emit(AuthFailure(failure.message));
      },
      (user) {
        _failedAttempts = 0;
        emit(AuthSuccess(user: user));
      },
    );
  }

  Future<void> _onGetUser(GetUserEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final result = await getUserUseCase(event.username);
    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (user) => emit(UserLoaded(user)),
    );
  }

  Future<void> _onUpdateUser(UpdateUserEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    final result = await updateUserUseCase(event.user);
    result.fold(
      (failure) => emit(AuthFailure(failure.message)),
      (_) => emit(UserUpdated(event.user)),
    );
  }

  Future<void> _onLogout(LogoutEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
  
  await logout();
    emit(LoggedOut());
  }

  @override
  Future<void> close() {
    _lockTimer?.cancel();
    return super.close();
  }
}
