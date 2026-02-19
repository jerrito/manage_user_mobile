import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final int id;
  final String userName;
  final String email;
  final String? phoneNumber;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? fullName;

  const UserEntity({
    required this.id,
    required this.userName,
    required this.email,
    this.phoneNumber,
    required this.createdAt,
    required this.updatedAt,
    this.fullName,
  });

  @override
  List<Object?> get props => [
    id,
    userName,
    email,
    phoneNumber,
    createdAt,
    updatedAt,
    fullName,
  ];
}
