// lib/features/profile/data/datasources/remote_profile_datasource.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/profile.dart';
import '../models/profile_model.dart';

abstract class RemoteProfileDataSource {
  Future<Profile> getProfile(String uid);
  Future<void> updateProfile(Profile profile);
  Future<String> uploadPhoto(String uid, String filePath);
}

class RemoteProfileDataSourceImpl implements RemoteProfileDataSource {
  final FirebaseFirestore firestore;

  RemoteProfileDataSourceImpl(this.firestore);

  @override
  Future<Profile> getProfile(String uid) async {
    final doc = await firestore.collection('profiles').doc(uid).get();
    if (!doc.exists || doc.data() == null) {
      throw Exception('Profile not found');
    }
    final model = ProfileModel.fromJson(doc.data()!);
    return model.toDomain();
  }

  @override
  Future<void> updateProfile(Profile profile) async {
    final model = ProfileModel.fromDomain(profile);
    await firestore.collection('profiles').doc(profile.uid).set(model.toJson(), SetOptions(merge: true));
  }

  @override
  Future<String> uploadPhoto(String uid, String filePath) async {
    // Placeholder upload logic
    return 'https://example.com/photos/$uid.jpg';
  }
}
