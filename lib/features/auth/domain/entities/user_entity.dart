

import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String uid;
  final String firstName;
  final String lastName;
  final String phoneNumber;
  final String email;
  final String? personalId;
  final String password;

  const UserEntity({
    required this.uid,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.email,
    required this.password,
    this.personalId,
  });

  @override
  List<Object?> get props => [uid, email, phoneNumber];
}

