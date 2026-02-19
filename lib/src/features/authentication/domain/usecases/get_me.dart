import 'package:dartz/dartz.dart';

import '../../../../core/use_case/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class GetMe extends UseCases<UserEntity, NoParams> {
  final AuthRepository repository;

  GetMe(this.repository);

  @override
  Future<Either<String, UserEntity>> call(NoParams params) {
    return repository.getMe();
  }
}
