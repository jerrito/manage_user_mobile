import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/use_case/usecase.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/get_me.dart';
import '../../domain/usecases/logout.dart';
import '../../domain/usecases/refresh_token.dart';
import '../../domain/usecases/sign_in.dart';
import '../../domain/usecases/sign_up.dart';
import '../../domain/usecases/update_profile.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  final SignUp _signUp;
  final SignIn _signIn;
  final GetMe _getMe;
  final UpdateProfile _updateProfile;
  final Logout _logout;
  final RefreshToken _refreshToken;

  AuthenticationBloc({
    required SignUp signUp,
    required SignIn signIn,
    required GetMe getMe,
    required UpdateProfile updateProfile,
    required Logout logout,
    required RefreshToken refreshToken,
  }) : _signUp = signUp,
       _signIn = signIn,
       _getMe = getMe,
       _updateProfile = updateProfile,
       _logout = logout,
       _refreshToken = refreshToken,
       super(AuthenticationInitial()) {
    on<SignUpRequested>(_onSignUp);
    on<SignInRequested>(_onSignIn);
    on<GetMeRequested>(_onGetMe);
    on<UpdateProfileRequested>(_onUpdateProfile);
    on<LogoutRequested>(_onLogout);
    on<RefreshTokenRequested>(_onRefreshToken);
  }

  Future<void> _onSignUp(
    SignUpRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoading());
    final result = await _signUp(
      SignUpParams(
        userName: event.userName,
        email: event.email,
        password: event.password,
        phoneNumber: event.phoneNumber,
        fullName: event.fullName ?? '',
      ),
    );
    result.fold(
      (error) => emit(AuthenticationError(error)),
      (data) => emit(SignUpSuccess(data.user)),
    );
  }

  Future<void> _onSignIn(
    SignInRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoading());
    final result = await _signIn(
      SignInParams(email: event.email, password: event.password),
    );
    result.fold(
      (error) => emit(AuthenticationError(error)),
      (data) => emit(Authenticated(data.user)),
    );
  }

  Future<void> _onGetMe(
    GetMeRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoading());
    final result = await _getMe(NoParams());
    result.fold(
      (error) => emit(AuthenticationError(error)),
      (user) => emit(Authenticated(user)),
    );
  }

  Future<void> _onUpdateProfile(
    UpdateProfileRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoading());
    final result = await _updateProfile(
      UpdateProfileParams(
        userName: event.userName,
        email: event.email,
        password: event.password,
      ),
    );
    result.fold(
      (error) => emit(AuthenticationError(error)),
      (user) => emit(ProfileUpdated(user)),
    );
  }

  Future<void> _onLogout(
    LogoutRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    emit(AuthenticationLoading());
    final result = await _logout(NoParams());
    result.fold(
      (error) => emit(AuthenticationError(error)),
      (_) => emit(Unauthenticated()),
    );
  }

  Future<void> _onRefreshToken(
    RefreshTokenRequested event,
    Emitter<AuthenticationState> emit,
  ) async {
    final result = await _refreshToken(NoParams());
    result.fold(
      (error) => emit(AuthenticationError(error)),
      (token) => emit(TokenRefreshed(token)),
    );
  }
}
