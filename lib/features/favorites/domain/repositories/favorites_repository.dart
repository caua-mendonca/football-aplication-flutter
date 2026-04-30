/// Favorites repository interface
abstract class FavoritesRepository {
  /// Add a movie to favorites
  Future<void> addFavorite({
    required String userId,
    required int movieId,
    required Map<String, dynamic> movieData,
  });

  /// Remove a movie from favorites
  Future<void> removeFavorite({
    required String userId,
    required int movieId,
  });

  /// Check if a movie is in favorites
  Future<bool> isFavorite({
    required String userId,
    required int movieId,
  });

  /// Get all favorites for a user
  Stream<List<Map<String, dynamic>>> getFavorites(String userId);
}
