import '../../domain/entities/movie.dart';
import '../../domain/repositories/movies_repository.dart';
import '../datasources/tmdb_datasource.dart';

/// Movies repository implementation
class MoviesRepositoryImpl implements MoviesRepository {
  final TmdbDatasource tmdbDatasource;

  MoviesRepositoryImpl(this.tmdbDatasource);

  @override
  Future<List<Movie>> searchMovies({
    required String query,
    int page = 1,
  }) async {
    final models = await tmdbDatasource.searchMovies(
      query: query,
      page: page,
    );
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<Movie>> getPopularMovies({int page = 1}) async {
    final models = await tmdbDatasource.getPopularMovies(page: page);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Movie> getMovieDetails(int movieId) async {
    final model = await tmdbDatasource.getMovieDetails(movieId);
    return model.toEntity();
  }

  @override
  Future<Movie> getTvShowDetails(int tvId) async {
    final model = await tmdbDatasource.getTvShowDetails(tvId);
    return model.toEntity();
  }
}
