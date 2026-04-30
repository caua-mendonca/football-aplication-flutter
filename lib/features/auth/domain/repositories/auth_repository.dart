import '../entities/user.dart';

/// Auth repository abstract interface
abstract class AuthRepository {
  /// Sign up a new user
  Future<User> signUp({
    required String email,
    required String password,
    required String displayName,
  });

  /// Login with email and password
  Future<User> login({
    required String email,
    required String password,
  });

  /// Logout current user
  Future<void> logout();

  /// Get current authenticated user
  Future<User?> getCurrentUser();

  /// Stream of authentication state changes
  Stream<User?> get authStateChanges;
}
