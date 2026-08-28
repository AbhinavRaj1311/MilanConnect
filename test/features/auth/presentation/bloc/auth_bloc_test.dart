// test/features/auth/presentation/bloc/auth_bloc_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:milan_connect/features/auth/domain/entities/user.dart';
import 'package:milan_connect/features/auth/domain/usecases/sign_in.dart';
import 'package:milan_connect/features/auth/domain/usecases/sign_up.dart';
import 'package:milan_connect/features/auth/presentation/bloc/auth_bloc.dart';

class MockSignIn extends Mock implements SignIn {}

class MockSignUp extends Mock implements SignUp {}

void main() {
  late AuthBloc authBloc;
  late MockSignIn mockSignIn;
  late MockSignUp mockSignUp;

  setUp(() {
    mockSignIn = MockSignIn();
    mockSignUp = MockSignUp();
    authBloc = AuthBloc(signIn: mockSignIn, signUp: mockSignUp);
  });

  const tUser = User(uid: '123', email: 'test@example.com', displayName: 'Test User');

  test('initial state should be AuthState.initial', () {
    expect(authBloc.state, const AuthState.initial());
  });

  blocTest<AuthBloc, AuthState>(
    'emits [loading, authenticated] when SignInRequested is successful',
    build: () {
      when(() => mockSignIn('test@example.com', 'password123'))
          .thenAnswer((_) async => const Right(tUser));
      return authBloc;
    },
    act: (bloc) => bloc.add(const SignInRequested(email: 'test@example.com', password: 'password123')),
    expect: () => [
      const AuthState.loading(),
      const AuthState.authenticated(tUser),
    ],
  );
}
