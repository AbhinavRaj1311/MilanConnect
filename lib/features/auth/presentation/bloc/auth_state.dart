// lib/features/auth/presentation/bloc/auth_state.dart
part of 'auth_bloc.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, failure }

class AuthState extends Equatable {
  final AuthStatus status;
  final User? user;
  final String? errorMessage;
  final bool isProfileComplete;

  const AuthState._({
    required this.status,
    this.user,
    this.errorMessage,
    this.isProfileComplete = false,
  });

  const AuthState.initial() : this._(status: AuthStatus.initial);
  const AuthState.loading() : this._(status: AuthStatus.loading);
  const AuthState.authenticated(User user, {bool isProfileComplete = false})
      : this._(status: AuthStatus.authenticated, user: user, isProfileComplete: isProfileComplete);
  const AuthState.unauthenticated() : this._(status: AuthStatus.unauthenticated);
  const AuthState.failure(String message) : this._(status: AuthStatus.failure, errorMessage: message);

  bool get isAuthenticated => status == AuthStatus.authenticated;
  bool get isLoading => status == AuthStatus.loading;
  bool get hasError => status == AuthStatus.failure;

  @override
  List<Object?> get props => [status, user, errorMessage, isProfileComplete];
}
