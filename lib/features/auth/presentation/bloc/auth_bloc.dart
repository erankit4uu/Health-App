import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:health_habit_assistant/features/auth/data/models/user_model.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

part 'auth_event.dart';

part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;
  final FirebaseFirestore _firebaseFirestore;

  AuthBloc(this.repository, this._firebaseFirestore) : super(AuthInitial()) {
    on<AuthCheckRequested>((event, emit) async {
      await emit.forEach(repository.authStatus,
          onData: (uid) =>
              uid != null ? Authenticated(uid) : Unauthenticated());
    });
    on<LoginRequested>((event, emit) async {
      emit(AuthLoading());
      final result = await repository.login(event.email, event.password);
      result.fold(
            (failure) => emit(Unauthenticated()),
            (user) => emit(Authenticated(user.uid)),
      );
    });
    on<RegisterSubmitted>((event, emit) async {
      emit(AuthLoading());
      final result = await repository.register(event.email, event.password, event.userData);
      var user = await FirebaseAuth.instance.currentUser;
      final finalUser = UserModel(
        uid: user!.uid,
        firstName: event.userData.firstName,
        lastName: event.userData.lastName,
        phoneNumber: event.userData.phoneNumber,
        email: event.userData.email, password: '',
      );
      final doc = await _firebaseFirestore.collection('users').doc(user.uid).set(finalUser.toMap());

      result.fold((l) => emit(Unauthenticated()), (r) => emit(Authenticated(user.uid)));
    });
    on<LogoutRequested>((event, emit) async => await repository.logout());
  }
}

