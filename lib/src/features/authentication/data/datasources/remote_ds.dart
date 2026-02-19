import 'package:user_management_system/src/core/api_service.dart';
import 'package:user_management_system/src/core/endpoints.dart';
import 'package:user_management_system/src/core/exception.dart';
import 'package:user_management_system/src/core/token_storage.dart';

import '../models/user_model.dart';

abstract class RemoteDataSource {
  Future<({UserModel user, String? token, String refreshToken})> signUp({
    required String userName,
    required String email,
    required String password,
    String? phoneNumber,
    required String fullName,
  });

  Future<({UserModel user, String token, String refreshToken})> signIn({
    required String email,
    required String password,
  });

  Future<UserModel> getMe();

  Future<UserModel> updateProfile({
    String? userName,
    String? email,
    String? password,
  });

  Future<void> logout();

  Future<String> refreshToken();
}

class RemoteDataSourceImpl implements RemoteDataSource {
  final ApiService apiService;
  final TokenStorage tokenStorage;

  RemoteDataSourceImpl({required this.apiService, required this.tokenStorage});

  Map<String, String> _authHeader(String token) => {
    'Authorization': 'Bearer $token',
  };

  @override
  Future<({UserModel user, String? token, String refreshToken})> signUp({
    required String userName,
    required String email,
    required String password,
    String? phoneNumber,
    required String fullName,
  }) async {
    try {
      final body = <String, dynamic>{
        'userName': userName,
        'fullName': fullName,
        'email': email,
        'password': password,
      };
      if (phoneNumber != null) body['phoneNumber'] = phoneNumber;

      final response = await apiService.post(Endpoints.signUp, data: body);

      final user = UserModel.fromJson(response['user']);
      final refreshToken = response['refreshToken'] as String;
      final token = response['token'] as String?;

      await tokenStorage.saveRefreshToken(refreshToken);
      if (token != null) await tokenStorage.saveAccessToken(token);

      return (user: user, token: token, refreshToken: refreshToken);
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Failed to sign up');
    }
  }

  @override
  Future<({UserModel user, String token, String refreshToken})> signIn({
    required String email,
    required String password,
  }) async {
    // try {
    final response = await apiService.post(
      Endpoints.signIn,
      data: {'email': email, 'password': password},
    );

    final user = UserModel.fromJson(response['user']);
    final token = response['token'] as String;
    final refreshToken = response['refreshToken'] as String;

    await tokenStorage.saveAccessToken(token);
    await tokenStorage.saveRefreshToken(refreshToken);

    return (user: user, token: token, refreshToken: refreshToken);
    // } on ApiException {
    //   rethrow;
    // } catch (e) {
    //   throw ApiException('Failed to sign in');
    // }
  }

  @override
  Future<UserModel> getMe() async {
    try {
      final token = await tokenStorage.getAccessToken();
      if (token == null) throw ApiException('Not authenticated');

      final response = await apiService.get(
        Endpoints.me,
        headers: _authHeader(token),
      );

      return UserModel.fromJson(response as Map<String, dynamic>);
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Failed to get profile');
    }
  }

  @override
  Future<UserModel> updateProfile({
    String? userName,
    String? email,
    String? password,
  }) async {
    try {
      final token = await tokenStorage.getAccessToken();
      if (token == null) throw ApiException('Not authenticated');

      final data = <String, dynamic>{};
      if (userName != null) data['userName'] = userName;
      if (email != null) data['email'] = email;
      if (password != null) data['password'] = password;

      final response = await apiService.put(
        Endpoints.update,
        data: data,
        headers: _authHeader(token),
      );

      return UserModel.fromJson(response as Map<String, dynamic>);
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Failed to update profile');
    }
  }

  @override
  Future<void> logout() async {
    try {
      final token = await tokenStorage.getAccessToken();
      if (token == null) throw ApiException('Not authenticated');

      await apiService.post(
        Endpoints.logout,
        data: {},
        headers: _authHeader(token),
      );

      await tokenStorage.clearTokens();
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Failed to logout');
    }
  }

  @override
  Future<String> refreshToken() async {
    try {
      final refresh = await tokenStorage.getRefreshToken();
      if (refresh == null) throw ApiException('No refresh token available');

      final response = await apiService.post(
        Endpoints.refresh,
        data: {},
        headers: _authHeader(refresh),
      );

      final newToken = response['token'] as String;
      await tokenStorage.saveAccessToken(newToken);

      return newToken;
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException('Failed to refresh token');
    }
  }
}
