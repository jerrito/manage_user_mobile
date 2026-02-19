import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/use_case/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class SignUp
    extends
        UseCases<
          ({UserEntity user, String? token, String refreshToken}),
          SignUpParams
        > {
  final AuthRepository repository;

  SignUp(this.repository);

  @override
  Future<
    Either<String, ({UserEntity user, String? token, String refreshToken})>
  >
  call(SignUpParams params) {
    return repository.signUp(
      userName: params.userName,
      email: params.email,
      password: params.password,
      phoneNumber: params.phoneNumber,
      fullName: params.fullName,
    );
  }
}

class SignUpParams extends Equatable {
  final String userName;
  final String fullName;
  final String email;
  final String password;
  final String? phoneNumber;

  const SignUpParams({
    required this.userName,
    required this.fullName,
    required this.email,
    required this.password,
    this.phoneNumber,
  });

  @override
  List<Object?> get props => [userName, fullName, email, password, phoneNumber];
}
