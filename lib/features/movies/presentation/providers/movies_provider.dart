import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/movie.dart';
import '../../data/datasources/tmdb_datasource.dart';
import '../../data/repositories/movies_repository_impl.dart';

// Providers para dependências
final apiClientProvider = Provider<ApiClient>((ref) => ApiClient());

final tmdbDatasourceProvider = Provider<TmdbDatasource>(
  (ref) => TmdbDatasource(ref.watch(apiClientProvider)),
);

final moviesRepositoryProvider = Provider<MoviesRepositoryImpl>(
  (ref) => MoviesRepositoryImpl(ref.watch(tmdbDatasourceProvider)),
);

// Estado para busca
final searchQueryProvider = StateProvider<String>((ref) => '');
final currentPageProvider = StateProvider<int>((ref) => 1);
final minRatingProvider = StateProvider<double?>((ref) => null);
final selectedYearProvider = StateProvider<int?>((ref) => null);

/// Popular movies provider
final popularMoviesProvider = FutureProvider.family<List<Movie>, int>((ref, page) {
  final moviesRepo = ref.watch(moviesRepositoryProvider);
  return moviesRepo.getPopularMovies(page: page);
});

/// Search movies provider
final searchMoviesProvider =
    FutureProvider.family<List<Movie>, (String, int)>((ref, params) {
  final (query, page) = params;
  if (query.isEmpty) {
    return [];
  }

  final moviesRepo = ref.watch(moviesRepositoryProvider);
  return moviesRepo.searchMovies(query: query, page: page);
});

/// Movie details provider
final movieDetailsProvider =
    FutureProvider.family<Movie, (int, String)>((ref, params) {
  final (movieId, mediaType) = params;
  final moviesRepo = ref.watch(moviesRepositoryProvider);

  if (mediaType == 'tv') {
    return moviesRepo.getTvShowDetails(movieId);
  } else {
    return moviesRepo.getMovieDetails(movieId);
  }
});

/// Combined movies provider - retorna filmes de futebol ou buscados conforme estado
final moviesProvider = FutureProvider<List<Movie>>((ref) {
  final searchQuery = ref.watch(searchQueryProvider);
  final currentPage = ref.watch(currentPageProvider);
  final minRating = ref.watch(minRatingProvider);
  final selectedYear = ref.watch(selectedYearProvider);

  // Busca por "football" por padrão se searchQuery estiver vazio
  final query = searchQuery.isEmpty ? 'football' : searchQuery;

  return ref.watch(searchMoviesProvider((query, currentPage))).when(
        data: (data) {
          var filtered = data;
          
          // Filtro por rating
          if (minRating != null) {
            filtered = filtered
                .where((movie) => (movie.voteAverage ?? 0) >= minRating)
                .toList();
          }
          
          // Filtro por ano
          if (selectedYear != null) {
            filtered = filtered
                .where((movie) =>
                    movie.releaseDate?.year == selectedYear)
                .toList();
          }
          
          return filtered;
        },
        loading: () => [],
        error: (err, st) => throw err,
      );
});
