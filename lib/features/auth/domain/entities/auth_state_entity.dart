import 'package:equatable/equatable.dart';
import 'user_entity.dart';

abstract class AuthStateEntity extends Equatable {
  const AuthStateEntity();

  @override
  List<Object?> get props => [];
}

class AuthInitialState extends AuthStateEntity {
  const AuthInitialState();
}

class AuthLoadingState extends AuthStateEntity {
  const AuthLoadingState();
}

class AuthenticatedState extends AuthStateEntity {
  final UserEntity user;
  final String accessToken;
  final String refreshToken;

  const AuthenticatedState({
    required this.user,
    required this.accessToken,
    required this.refreshToken,
  });

  @override
  List<Object?> get props => [user, accessToken, refreshToken];
}

class UnauthenticatedState extends AuthStateEntity {
  final String? message;

  const UnauthenticatedState({this.message});

  @override
  List<Object?> get props => [message];
}

class AuthErrorState extends AuthStateEntity {
  final String message;

  const AuthErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}