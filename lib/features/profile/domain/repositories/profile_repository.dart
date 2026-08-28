// lib/features/profile/domain/repositories/profile_repository.dart
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../entities/profile.dart';

abstract class ProfileRepository {
  Future<Either<Failure, Profile>> getProfile(String uid);
  Future<Either<Failure, void>> updateProfile(Profile profile);
  Future<Either<Failure, String>> uploadPhoto(String uid, String filePath);
}
