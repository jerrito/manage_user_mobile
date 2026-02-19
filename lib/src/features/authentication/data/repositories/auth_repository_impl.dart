import 'package:dartz/dartz.dart';

import '../../../../core/exception.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/remote_ds.dart';

class AuthRepositoryImpl implements AuthRepository {
  final RemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<
    Either<String, ({UserEntity user, String? token, String refreshToken})>
  >
  signUp({
    required String fullName,
    required String userName,
    required String email,
    required String password,
    String? phoneNumber,
  }) async {
    try {
      final result = await remoteDataSource.signUp(
        userName: userName,
        email: email,
        password: password,
        phoneNumber: phoneNumber,
        fullName: fullName,
      );
      return Right(result);
    } on ApiException catch (e) {
      return Left(e.message);
    }
  }

  @override
  Future<Either<String, ({UserEntity user, String token, String refreshToken})>>
  signIn({required String email, required String password}) async {
    try {
      final result = await remoteDataSource.signIn(
        email: email,
        password: password,
      );
      return Right(result);
    } on ApiException catch (e) {
      return Left(e.message);
    }
  }

  @override
  Future<Either<String, UserEntity>> getMe() async {
    try {
      final user = await remoteDataSource.getMe();
      return Right(user);
    } on ApiException catch (e) {
      return Left(e.message);
    }
  }

  @override
  Future<Either<String, UserEntity>> updateProfile({
    String? userName,
    String? email,
    String? password,
  }) async {
    try {
      final user = await remoteDataSource.updateProfile(
        userName: userName,
        email: email,
        password: password,
      );
      return Right(user);
    } on ApiException catch (e) {
      return Left(e.message);
    }
  }

  @override
  Future<Either<String, void>> logout() async {
    try {
      await remoteDataSource.logout();
      return const Right(null);
    } on ApiException catch (e) {
      return Left(e.message);
    }
  }

  @override
  Future<Either<String, String>> refreshToken() async {
    try {
      final token = await remoteDataSource.refreshToken();
      return Right(token);
    } on ApiException catch (e) {
      return Left(e.message);
    }
  }
}
