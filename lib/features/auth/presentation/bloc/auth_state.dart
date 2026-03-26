part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  @override List<Object> get props => [];
}

class AuthInitial extends AuthState {}

class Authenticated extends AuthState {
  final String uid;

  Authenticated(this.uid);
}

class Unauthenticated extends AuthState {}

class AuthLoading extends AuthState {}