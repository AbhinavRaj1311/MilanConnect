// lib/features/auth/domain/usecases/sign_in.dart
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class SignIn {
  final AuthRepository repository;
  SignIn(this.repository);

  Future<Either<Failure, User>> call(String email, String password) {
    return repository.signInWithEmail(email, password);
  }
}
