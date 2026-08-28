// lib/features/profile/data/repositories/profile_repository_impl.dart
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/entities/profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/remote_profile_datasource.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final RemoteProfileDataSource _remote;

  ProfileRepositoryImpl(this._remote);

  @override
  Future<Either<Failure, Profile>> getProfile(String uid) async {
    try {
      final profile = await _remote.getProfile(uid);
      return Right(profile);
    } catch (e) {
      return const Left(NetworkFailure('Failed to fetch profile'));
    }
  }

  @override
  Future<Either<Failure, void>> updateProfile(Profile profile) async {
    try {
      await _remote.updateProfile(profile);
      return const Right(null);
    } catch (e) {
      return const Left(NetworkFailure('Failed to update profile'));
    }
  }

  @override
  Future<Either<Failure, String>> uploadPhoto(String uid, String filePath) async {
    try {
      final url = await _remote.uploadPhoto(uid, filePath);
      return Right(url);
    } catch (e) {
      return const Left(NetworkFailure('Failed to upload photo'));
    }
  }
}
