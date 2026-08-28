// test/features/auth/domain/usecases/sign_in_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:milan_connect/features/auth/domain/entities/user.dart';
import 'package:milan_connect/features/auth/domain/repositories/auth_repository.dart';
import 'package:milan_connect/features/auth/domain/usecases/sign_in.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late SignIn usecase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    usecase = SignIn(mockRepository);
  });

  const tEmail = 'test@example.com';
  const tPassword = 'password123';
  const tUser = User(uid: '123', email: tEmail, displayName: 'Test User');

  test('should return User from AuthRepository when sign in is successful', () async {
    when(() => mockRepository.signInWithEmail(tEmail, tPassword))
        .thenAnswer((_) async => const Right(tUser));

    final result = await usecase(tEmail, tPassword);

    expect(result, const Right(tUser));
    verify(() => mockRepository.signInWithEmail(tEmail, tPassword)).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
