import 'package:dartz/dartz.dart';

import '../../../../core/use_case/usecase.dart';
import '../repositories/auth_repository.dart';

class RefreshToken extends UseCases<String, NoParams> {
  final AuthRepository repository;

  RefreshToken(this.repository);

  @override
  Future<Either<String, String>> call(NoParams params) {
    return repository.refreshToken();
  }
}
