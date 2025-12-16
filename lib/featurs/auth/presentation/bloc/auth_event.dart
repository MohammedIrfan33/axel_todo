import 'package:equatable/equatable.dart';
import 'package:todo/featurs/auth/domain/entities/user_entity.dart';


abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class RegisterUserEvent extends AuthEvent {
  final User user;
  RegisterUserEvent(this.user);

  @override
  List<Object?> get props => [user];
}

class LoginUserEvent extends AuthEvent {
  final String username;
  final String password;
  final bool rememberMe;
  LoginUserEvent(this.username, this.password, {this.rememberMe = false});

  @override
  List<Object?> get props => [username, password, rememberMe];
}



// New event to fetch user data
class GetUserEvent extends AuthEvent {
  final String username;
  GetUserEvent(this.username);

  @override
  List<Object?> get props => [username];
}

// Event to update user profile
class UpdateUserEvent extends AuthEvent {
  final User user;
  UpdateUserEvent(this.user);

  @override
  List<Object?> get props => [user];
}

// Event to logout user
class LogoutEvent extends AuthEvent {}

