import 'package:dartz/dartz.dart';

import '../../../../core/use_case/usecase.dart';
import '../repositories/auth_repository.dart';

class Logout extends UseCases<void, NoParams> {
  final AuthRepository repository;

  Logout(this.repository);

  @override
  Future<Either<String, void>> call(NoParams params) {
    return repository.logout();
  }
}
