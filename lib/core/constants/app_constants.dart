/// App-wide constants
class AppConstants {
  // TMDB API Configuration
  static const String tmdbBaseUrl = 'https://api.themoviedb.org/3';
  static const String tmdbApiKey = '935a16d9565ef1681bf6be7472d050bb'; // TMDB API Key - Valid
  static const String tmdbImageBaseUrl = 'https://image.tmdb.org/t/p/w342';
  static const String tmdbImageOriginal = 'https://image.tmdb.org/t/p/original';

  // Search queries for football movies
  static const List<String> footballSearchQueries = [
    'football',
    'soccer',
    'futebol',
  ];

  // Firebase Collection Names
  static const String usersCollection = 'users';
  static const String favoritesCollection = 'favorites';

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration connectionTimeout = Duration(seconds: 15);

  // Pagination
  static const int pageSize = 20;
}
