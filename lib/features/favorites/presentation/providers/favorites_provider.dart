import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/datasources/firestore_favorites_datasource.dart';
import '../../data/repositories/favorites_repository_impl.dart';
import '../../../movies/data/models/movie_model.dart';

// Providers para dependências
final firestoreFavoritesProvider = Provider<FirestoreFavoritesDatasource>(
  (ref) => FirestoreFavoritesDatasource(),
);

final favoritesRepositoryProvider = Provider<FavoritesRepositoryImpl>(
  (ref) => FavoritesRepositoryImpl(ref.watch(firestoreFavoritesProvider)),
);

/// Stream dos filmes favoritados do usuário
final userFavoritesProvider =
    StreamProvider<List<Map<String, dynamic>>>((ref) {
  final user = ref.watch(currentUserProvider).value;
  if (user == null) {
    return Stream.value([]);
  }

  final favoritesRepo = ref.watch(favoritesRepositoryProvider);
  return favoritesRepo.getFavorites(user.uid);
});

/// Verificar se um filme está nos favoritos
final isFavoriteProvider = FutureProvider.family<bool, int>((ref, movieId) {
  final user = ref.watch(currentUserProvider).value;
  if (user == null) {
    return false;
  }

  final favoritesRepo = ref.watch(favoritesRepositoryProvider);
  return favoritesRepo.isFavorite(userId: user.uid, movieId: movieId);
});

/// Notifier para gerenciar ações de favoritos
class FavoritesNotifier extends StateNotifier<AsyncValue<void>> {
  final FavoritesRepositoryImpl _repository;
  final String _userId;

  FavoritesNotifier(this._repository, this._userId)
      : super(const AsyncValue.data(null));

  Future<void> toggleFavorite({
    required int movieId,
    required Map<String, dynamic> movieData,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() async {
      final isFav = await _repository.isFavorite(
        userId: _userId,
        movieId: movieId,
      );

      if (isFav) {
        await _repository.removeFavorite(
          userId: _userId,
          movieId: movieId,
        );
      } else {
        await _repository.addFavorite(
          userId: _userId,
          movieId: movieId,
          movieData: movieData,
        );
      }
    });
  }

  Future<void> addFavorite({
    required int movieId,
    required Map<String, dynamic> movieData,
  }) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() {
      return _repository.addFavorite(
        userId: _userId,
        movieId: movieId,
        movieData: movieData,
      );
    });
  }

  Future<void> removeFavorite({required int movieId}) async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(() {
      return _repository.removeFavorite(
        userId: _userId,
        movieId: movieId,
      );
    });
  }
}

final favoritesNotifierProvider = StateNotifierProvider.family<
    FavoritesNotifier,
    AsyncValue<void>,
    String>((ref, userId) {
  final favoritesRepo = ref.watch(favoritesRepositoryProvider);
  return FavoritesNotifier(favoritesRepo, userId);
});
