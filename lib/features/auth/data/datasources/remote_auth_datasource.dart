// lib/features/auth/data/datasources/remote_auth_datasource.dart
import 'package:firebase_auth/firebase_auth.dart' as fb;

abstract class RemoteAuthDataSource {
  Future<fb.UserCredential> signInWithEmail(String email, String password);
  Future<fb.UserCredential> signUpWithEmail(String email, String password, String name);
  Future<void> signOut();
  fb.User? getCurrentUser();
}

class RemoteAuthDataSourceImpl implements RemoteAuthDataSource {
  final fb.FirebaseAuth firebaseAuth;

  RemoteAuthDataSourceImpl(this.firebaseAuth);

  @override
  Future<fb.UserCredential> signInWithEmail(String email, String password) async {
    return await firebaseAuth.signInWithEmailAndPassword(email: email, password: password);
  }

  @override
  Future<fb.UserCredential> signUpWithEmail(String email, String password, String name) async {
    final cred = await firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
    await cred.user?.updateDisplayName(name);
    return cred;
  }

  @override
  Future<void> signOut() async {
    await firebaseAuth.signOut();
  }

  @override
  fb.User? getCurrentUser() {
    return firebaseAuth.currentUser;
  }
}
