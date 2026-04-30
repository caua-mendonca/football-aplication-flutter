import 'package:firebase_auth/firebase_auth.dart' as fb;
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../../../core/exceptions/app_exceptions.dart';

/// Firebase Authentication Data Source
class FirebaseAuthDatasource implements AuthRepository {
  final fb.FirebaseAuth _firebaseAuth;

  FirebaseAuthDatasource({fb.FirebaseAuth? firebaseAuth})
      : _firebaseAuth = firebaseAuth ?? fb.FirebaseAuth.instance;

  @override
  Future<User> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        throw AuthException('Failed to create user');
      }

      // Update display name
      await firebaseUser.updateDisplayName(displayName);
      await firebaseUser.reload();

      return _firebaseUserToEntity(firebaseUser);
    } on fb.FirebaseAuthException catch (e) {
      throw AuthException(_handleFirebaseError(e.code));
    }
  }

  @override
  Future<User> login({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        throw AuthException('Failed to sign in');
      }

      return _firebaseUserToEntity(firebaseUser);
    } on fb.FirebaseAuthException catch (e) {
      throw AuthException(_handleFirebaseError(e.code));
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _firebaseAuth.signOut();
    } on fb.FirebaseAuthException catch (e) {
      throw AuthException(_handleFirebaseError(e.code));
    }
  }

  @override
  Future<User?> getCurrentUser() async {
    try {
      final firebaseUser = _firebaseAuth.currentUser;
      return firebaseUser != null ? _firebaseUserToEntity(firebaseUser) : null;
    } catch (e) {
      throw AuthException('Failed to get current user');
    }
  }

  @override
  Stream<User?> get authStateChanges {
    return _firebaseAuth.authStateChanges().map<User?>((firebaseUser) {
      return firebaseUser != null ? _firebaseUserToEntity(firebaseUser) : null;
    });
  }

  /// Convert Firebase user to app User entity
  User _firebaseUserToEntity(fb.User firebaseUser) {
    return User(
      uid: firebaseUser.uid,
      email: firebaseUser.email ?? '',
      displayName: firebaseUser.displayName,
      photoUrl: firebaseUser.photoURL,
      createdAt: firebaseUser.metadata.creationTime ?? DateTime.now(),
    );
  }

  /// Handle Firebase auth error codes
  String _handleFirebaseError(String code) {
    switch (code) {
      case 'weak-password':
        return 'The password provided is too weak';
      case 'email-already-in-use':
        return 'An account already exists for that email';
      case 'invalid-email':
        return 'Invalid email address';
      case 'user-disabled':
        return 'This account has been disabled';
      case 'user-not-found':
        return 'No account found with this email';
      case 'wrong-password':
        return 'Wrong password';
      case 'operation-not-allowed':
        return 'Operation not allowed';
      default:
        return 'An error occurred: $code';
    }
  }
}
