import 'package:football_movies_app/features/movies/domain/entities/movie.dart';

/// Favorite entity representing a movie saved to favorites
class Favorite {
  final String id;
  final String userId;
  final Movie movie;
  final DateTime addedAt;

  Favorite({
    required this.id,
    required this.userId,
    required this.movie,
    required this.addedAt,
  });

  Favorite copyWith({
    String? id,
    String? userId,
    Movie? movie,
    DateTime? addedAt,
  }) {
    return Favorite(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      movie: movie ?? this.movie,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  @override
  String toString() =>
      'Favorite(id: $id, userId: $userId, movieId: ${movie.id})';
}
