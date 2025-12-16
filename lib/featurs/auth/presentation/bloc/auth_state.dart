import 'package:equatable/equatable.dart';
import '../../domain/entities/user_entity.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class AuthSuccess extends AuthState {
  final User? user;
  AuthSuccess({this.user});
  @override
  List<Object?> get props => [user];
}
class AuthFailure extends AuthState {
  final String message;
  AuthFailure(this.message);
  @override
  List<Object?> get props => [message];
}
class AuthLocked extends AuthState {
  final int remainingSeconds;
  AuthLocked(this.remainingSeconds);
  @override
  List<Object?> get props => [remainingSeconds];
}
class UserLoaded extends AuthState {
  final User user;
  UserLoaded(this.user);
  @override
  List<Object?> get props => [user];
}
class UserUpdated extends AuthState {
  final User user;
  UserUpdated(this.user);
  @override
  List<Object?> get props => [user];
}
class LoggedOut extends AuthState {}
