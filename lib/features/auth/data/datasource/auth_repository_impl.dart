import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:health_habit_assistant/core/error/failures.dart';

import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl extends AuthRepository {
  final FirebaseAuth _auth;
  final FirebaseFirestore firestore;


  AuthRepositoryImpl(this._auth, this.firestore);
  
  @override
  Stream<String?> get authStatus => _auth.authStateChanges().map((user) => user?.uid);


  @override
  Future<Either<Failure, UserModel>> register(String email, String password, UserModel userModel) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);

      final finalUser = UserModel(
        uid: credential.user!.uid,
        firstName: userModel.firstName,
        lastName: userModel.lastName,
        phoneNumber: userModel.phoneNumber,
        email: userModel.email,
        password: password,
        personalId: credential.user!.uid
      );

      final doc = await firestore.collection('users').doc(finalUser.uid).set(
          finalUser.toMap());
      return finalUser != null ? Right(UserModel.fromMap(finalUser.toMap(), credential.user!.uid)) : Right(UserModel(
        uid: credential.user!.uid,
        firstName: '',
        lastName: '',
        phoneNumber: '',
        email: email,
        password: '',
      ));
    } on FirebaseException catch (e) {
      // Handle specific Firebase errors (permissions, network, etc.)
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      // Catch-all for unexpected errors
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserModel>> login(String email, String password) async {
    try{
    final credential = await _auth.signInWithEmailAndPassword(
        email: email, password: password);
    final doc = await firestore.collection('users').doc(credential.user!.uid).get();
    return doc.exists ? Right(UserModel.fromMap(doc.data()!, credential.user!.uid)) : Right(UserModel(
      uid: credential.user!.uid,
      firstName: '',
      lastName: '',
      phoneNumber: '',
      email: email,
      password: '',
    ));
    } on FirebaseException catch (e) {
      // Handle specific Firebase errors (permissions, network, etc.)
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      // Catch-all for unexpected errors
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<void> logout() => _auth.signOut();

  // @override
  // Future<UserModel?> getCurrentUser() async {
  //   final user = _auth.currentUser;
  //   if (user == null) return null;
  //   final doc = await firestore.collection('users').doc(user.uid).get();
  //   return doc.exists ? UserModel.fromMap(doc.data()!, user.uid) : null;
  // }
  
}