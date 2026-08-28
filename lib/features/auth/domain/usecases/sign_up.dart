// lib/features/auth/domain/usecases/sign_up.dart
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/user.dart';
import '../repositories/auth_repository.dart';

class SignUp {
  final AuthRepository repository;
  SignUp(this.repository);

  Future<Either<Failure, User>> call(String email, String password, String name) {
    return repository.signUpWithEmail(email, password, name);
  }
}
