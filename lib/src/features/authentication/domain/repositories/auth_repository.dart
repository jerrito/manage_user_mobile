import 'package:dartz/dartz.dart';

import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<
    Either<String, ({UserEntity user, String? token, String refreshToken})>
  >
  signUp({
    required String userName,
    required String fullName,
    required String email,
    required String password,
    String? phoneNumber,
  });

  Future<Either<String, ({UserEntity user, String token, String refreshToken})>>
  signIn({required String email, required String password});

  Future<Either<String, UserEntity>> getMe();

  Future<Either<String, UserEntity>> updateProfile({
    String? userName,
    String? email,
    String? password,
  });

  Future<Either<String, void>> logout();

  Future<Either<String, String>> refreshToken();
}
