import '../../domain/repositories/favorites_repository.dart';
import '../datasources/firestore_favorites_datasource.dart';

/// Favorites repository implementation
class FavoritesRepositoryImpl implements FavoritesRepository {
  final FirestoreFavoritesDatasource firestore;

  FavoritesRepositoryImpl(this.firestore);

  @override
  Future<void> addFavorite({
    required String userId,
    required int movieId,
    required Map<String, dynamic> movieData,
  }) {
    return firestore.addFavorite(
      userId: userId,
      movieId: movieId,
      movieData: movieData,
    );
  }

  @override
  Future<void> removeFavorite({
    required String userId,
    required int movieId,
  }) {
    return firestore.removeFavorite(userId: userId, movieId: movieId);
  }

  @override
  Future<bool> isFavorite({
    required String userId,
    required int movieId,
  }) {
    return firestore.isFavorite(userId: userId, movieId: movieId);
  }

  @override
  Stream<List<Map<String, dynamic>>> getFavorites(String userId) {
    return firestore.getFavorites(userId);
  }
}
