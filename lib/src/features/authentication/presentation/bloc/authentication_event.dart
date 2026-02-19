part of 'authentication_bloc.dart';

abstract class AuthenticationEvent extends Equatable {
  const AuthenticationEvent();

  @override
  List<Object?> get props => [];
}

class SignUpRequested extends AuthenticationEvent {
  final String userName;
  final String email;
  final String password;
  final String? phoneNumber;

  const SignUpRequested({
    required this.userName,
    required this.email,
    required this.password,
    this.phoneNumber,
  });

  @override
  List<Object?> get props => [userName, email, password, phoneNumber];
}

class SignInRequested extends AuthenticationEvent {
  final String email;
  final String password;

  const SignInRequested({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}

class GetMeRequested extends AuthenticationEvent {}

class UpdateProfileRequested extends AuthenticationEvent {
  final String? userName;
  final String? email;
  final String? password;

  const UpdateProfileRequested({this.userName, this.email, this.password});

  @override
  List<Object?> get props => [userName, email, password];
}

class LogoutRequested extends AuthenticationEvent {}

class RefreshTokenRequested extends AuthenticationEvent {}
