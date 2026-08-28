// lib/features/auth/data/repositories/auth_repository_impl.dart
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/remote_auth_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final RemoteAuthDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, User>> signInWithEmail(String email, String password) async {
    try {
      final cred = await remoteDataSource.signInWithEmail(email, password);
      final fbUser = cred.user!;
      return Right(User(
        uid: fbUser.uid,
        email: fbUser.email ?? '',
        displayName: fbUser.displayName,
        photoUrl: fbUser.photoURL,
        isEmailVerified: fbUser.emailVerified,
      ));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> signUpWithEmail(String email, String password, String name) async {
    try {
      final cred = await remoteDataSource.signUpWithEmail(email, password, name);
      final fbUser = cred.user!;
      return Right(User(
        uid: fbUser.uid,
        email: fbUser.email ?? '',
        displayName: name,
        photoUrl: fbUser.photoURL,
        isEmailVerified: fbUser.emailVerified,
      ));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> signOut() async {
    try {
      await remoteDataSource.signOut();
      return const Right(null);
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User?>> getCurrentUser() async {
    try {
      final fbUser = remoteDataSource.getCurrentUser();
      if (fbUser == null) return const Right(null);
      return Right(User(
        uid: fbUser.uid,
        email: fbUser.email ?? '',
        displayName: fbUser.displayName,
        photoUrl: fbUser.photoURL,
        isEmailVerified: fbUser.emailVerified,
      ));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }
}
