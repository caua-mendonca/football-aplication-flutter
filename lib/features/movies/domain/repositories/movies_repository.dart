import '../entities/movie.dart';

/// Movies repository interface
abstract class MoviesRepository {
  /// Search movies by query
  Future<List<Movie>> searchMovies({
    required String query,
    int page = 1,
  });

  /// Get popular movies
  Future<List<Movie>> getPopularMovies({int page = 1});

  /// Get movie details
  Future<Movie> getMovieDetails(int movieId);

  /// Get TV show details
  Future<Movie> getTvShowDetails(int tvId);
}
