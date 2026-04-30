import '../../../../core/constants/app_constants.dart';
import '../../../../core/exceptions/app_exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/movie_model.dart';

/// TMDB API Data Source
class TmdbDatasource {
  final ApiClient apiClient;

  TmdbDatasource(this.apiClient);

  /// Search movies by query
  Future<List<MovieModel>> searchMovies({
    required String query,
    int page = 1,
  }) async {
    try {
      final response = await apiClient.get(
        '/search/multi',
        queryParameters: {
          'query': query,
          'page': page,
          'include_adult': false,
        },
      );

      final results = response['results'] as List?;
      if (results == null) {
        return [];
      }

      print('✓ Total results: ${results.length}');
      final filtered = results
          .where((item) => item['media_type'] == 'movie' ||
              item['media_type'] == 'tv')
          .toList();
      print('✓ Filtered (movie/tv): ${filtered.length}');
      
      final movies = <MovieModel>[];
      for (var json in filtered) {
        try {
          print('Processing: ${json['title'] ?? json['name']} (${json['id']})');
          final movie = MovieModel.fromJson(json);
          movies.add(movie);
        } catch (e) {
          print('✗ Error parsing movie: $e');
          print('  JSON: $json');
        }
      }
      
      print('✓ Successfully parsed: ${movies.length} movies');
      return movies;
    } catch (e) {
      print('✗ Search error: $e');
      throw ApiException('Failed to search movies: $e');
    }
  }

  /// Get popular movies
  Future<List<MovieModel>> getPopularMovies({int page = 1}) async {
    try {
      final response = await apiClient.get(
        '/movie/popular',
        queryParameters: {'page': page},
      );

      final results = response['results'] as List?;
      if (results == null) {
        return [];
      }

      return results
          .map<MovieModel>((json) => MovieModel.fromJson(json))
          .toList();
    } catch (e) {
      throw ApiException('Failed to get popular movies: $e');
    }
  }

  /// Get movie details
  Future<MovieModel> getMovieDetails(int movieId) async {
    try {
      final response = await apiClient.get('/movie/$movieId');
      return MovieModel.fromJson(response);
    } catch (e) {
      throw ApiException('Failed to get movie details: $e');
    }
  }

  /// Get TV show details
  Future<MovieModel> getTvShowDetails(int tvId) async {
    try {
      final response = await apiClient.get('/tv/$tvId');
      return MovieModel.fromJson(response);
    } catch (e) {
      throw ApiException('Failed to get TV show details: $e');
    }
  }
}
