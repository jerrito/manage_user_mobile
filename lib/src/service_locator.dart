import 'package:data_connection_checker_nulls/data_connection_checker_nulls.dart';
import 'package:get_it/get_it.dart';

import 'core/api_service.dart';
import 'core/connection_checker.dart';
import 'core/token_storage.dart';
import 'features/authentication/data/datasources/remote_ds.dart';
import 'features/authentication/data/repositories/auth_repository_impl.dart';
import 'features/authentication/domain/repositories/auth_repository.dart';
import 'features/authentication/domain/usecases/get_me.dart';
import 'features/authentication/domain/usecases/logout.dart';
import 'features/authentication/domain/usecases/refresh_token.dart';
import 'features/authentication/domain/usecases/sign_in.dart';
import 'features/authentication/domain/usecases/sign_up.dart';
import 'features/authentication/domain/usecases/update_profile.dart';
import 'features/authentication/presentation/bloc/authentication_bloc.dart';

final sl = GetIt.instance;

void init() {
  _registerCore();
  _registerAuth();
}

void _registerCore() {
  sl.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(dataConnectionChecker: DataConnectionChecker()),
  );

  sl.registerLazySingleton<ApiService>(
    () => ApiService(networkInfo: sl()),
  );

  sl.registerLazySingleton<TokenStorage>(() => TokenStorage());
}

void _registerAuth() {
  // Bloc
  sl.registerFactory<AuthenticationBloc>(
    () => AuthenticationBloc(
      signUp: sl(),
      signIn: sl(),
      getMe: sl(),
      updateProfile: sl(),
      logout: sl(),
      refreshToken: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => SignUp(sl()));
  sl.registerLazySingleton(() => SignIn(sl()));
  sl.registerLazySingleton(() => GetMe(sl()));
  sl.registerLazySingleton(() => UpdateProfile(sl()));
  sl.registerLazySingleton(() => Logout(sl()));
  sl.registerLazySingleton(() => RefreshToken(sl()));

  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDataSource: sl()),
  );

  // Data source
  sl.registerLazySingleton<RemoteDataSource>(
    () => RemoteDataSourceImpl(
      apiService: sl(),
      tokenStorage: sl(),
    ),
  );
}
