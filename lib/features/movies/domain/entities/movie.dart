/// Movie entity representing a movie from TMDB
class Movie {
  final int id;
  final String title;
  final String? overview;
  final String? posterPath;
  final String? backdropPath;
  final double? voteAverage;
  final DateTime? releaseDate;
  final List<int>? genreIds;
  final bool? video;
  final String? mediaType;
  final double? popularity;

  Movie({
    required this.id,
    required this.title,
    this.overview,
    this.posterPath,
    this.backdropPath,
    this.voteAverage,
    this.releaseDate,
    this.genreIds,
    this.video,
    this.mediaType,
    this.popularity,
  });

  Movie copyWith({
    int? id,
    String? title,
    String? overview,
    String? posterPath,
    String? backdropPath,
    double? voteAverage,
    DateTime? releaseDate,
    List<int>? genreIds,
    bool? video,
    String? mediaType,
    double? popularity,
  }) {
    return Movie(
      id: id ?? this.id,
      title: title ?? this.title,
      overview: overview ?? this.overview,
      posterPath: posterPath ?? this.posterPath,
      backdropPath: backdropPath ?? this.backdropPath,
      voteAverage: voteAverage ?? this.voteAverage,
      releaseDate: releaseDate ?? this.releaseDate,
      genreIds: genreIds ?? this.genreIds,
      video: video ?? this.video,
      mediaType: mediaType ?? this.mediaType,
      popularity: popularity ?? this.popularity,
    );
  }

  @override
  String toString() =>
      'Movie(id: $id, title: $title, voteAverage: $voteAverage)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Movie &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          title == other.title;

  @override
  int get hashCode => id.hashCode ^ title.hashCode;
}
