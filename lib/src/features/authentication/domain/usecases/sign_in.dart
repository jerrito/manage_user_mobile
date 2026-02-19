import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/use_case/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class SignIn
    extends
        UseCases<
          ({UserEntity user, String token, String refreshToken}),
          SignInParams
        > {
  final AuthRepository repository;

  SignIn(this.repository);

  @override
  Future<Either<String, ({UserEntity user, String token, String refreshToken})>>
  call(SignInParams params) {
    return repository.signIn(email: params.email, password: params.password);
  }
}

class SignInParams extends Equatable {
  final String email;
  final String password;

  const SignInParams({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}
