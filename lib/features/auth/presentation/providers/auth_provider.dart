import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../data/datasources/firebase_auth_datasource.dart';
import '../../domain/entities/user.dart';

// Providers para dependências
final firebaseAuthProvider =
    Provider<fb.FirebaseAuth>((ref) => fb.FirebaseAuth.instance);

final authDatasourceProvider = Provider<FirebaseAuthDatasource>(
  (ref) => FirebaseAuthDatasource(
    firebaseAuth: ref.watch(firebaseAuthProvider),
  ),
);

// Stream provider para monitorar estado de autenticação
final authStateProvider = StreamProvider<User?>((ref) {
  final authDatasource = ref.watch(authDatasourceProvider);
  return authDatasource.authStateChanges;
});

// Provider para usuário atual
final currentUserProvider = FutureProvider<User?>((ref) {
  final authDatasource = ref.watch(authDatasourceProvider);
  return authDatasource.getCurrentUser();
});

// Notifier para gerenciar ações de autenticação
class AuthNotifier extends StateNotifier<AsyncValue<User?>> {
  final FirebaseAuthDatasource _authDatasource;

  AuthNotifier(this._authDatasource) : super(const AsyncValue.data(null));

  Future<void> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() {
      return _authDatasource.signUp(
        email: email,
        password: password,
        displayName: displayName,
      );
    });
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() {
      return _authDatasource.login(email: email, password: password);
    });
  }

  Future<void> logout() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() {
      return _authDatasource.logout().then((_) => null);
    });
  }
}

final authNotifierProvider =
    StateNotifierProvider<AuthNotifier, AsyncValue<User?>>((ref) {
  final authDatasource = ref.watch(authDatasourceProvider);
  return AuthNotifier(authDatasource);
});
