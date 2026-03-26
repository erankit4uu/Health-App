part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class AuthCheckRequested extends AuthEvent {}

class LoginRequested extends AuthEvent {
  final String email, password;

  LoginRequested(this.email, this.password);
}
class RegisterSubmitted extends AuthEvent {
  final String email, password;
  final UserModel userData;

  RegisterSubmitted(this.email, this.password, this.userData);
}

class LogoutRequested extends AuthEvent {}
