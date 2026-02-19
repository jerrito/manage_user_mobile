import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/use_case/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class UpdateProfile extends UseCases<UserEntity, UpdateProfileParams> {
  final AuthRepository repository;

  UpdateProfile(this.repository);

  @override
  Future<Either<String, UserEntity>> call(UpdateProfileParams params) {
    return repository.updateProfile(
      userName: params.userName,
      email: params.email,
      password: params.password,
    );
  }
}

class UpdateProfileParams extends Equatable {
  final String? userName;
  final String? email;
  final String? password;

  const UpdateProfileParams({this.userName, this.email, this.password});

  @override
  List<Object?> get props => [userName, email, password];
}
