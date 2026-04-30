import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/movie.dart';

part 'movie_model.freezed.dart';
part 'movie_model.g.dart';

/// Movie model for JSON serialization from TMDB API
@freezed
class MovieModel with _$MovieModel {
  const factory MovieModel({
    required int id,
    String? title,
    @JsonKey(name: 'name') String? name,
    @JsonKey(name: 'overview') String? overview,
    @JsonKey(name: 'poster_path') String? posterPath,
    @JsonKey(name: 'backdrop_path') String? backdropPath,
    @JsonKey(name: 'vote_average') double? voteAverage,
    @JsonKey(name: 'release_date') String? releaseDate,
    @JsonKey(name: 'genre_ids') List<int>? genreIds,
    bool? video,
    @JsonKey(name: 'media_type') String? mediaType,
    double? popularity,
  }) = _MovieModel;

  factory MovieModel.fromJson(Map<String, dynamic> json) =>
      _$MovieModelFromJson(json);

  /// Convert MovieModel to Movie entity
  const MovieModel._();

  Movie toEntity() {
    final finalTitle = title ?? name ?? 'Untitled';
    return Movie(
      id: id,
      title: finalTitle,
      overview: overview,
      posterPath: posterPath,
      backdropPath: backdropPath,
      voteAverage: voteAverage,
      releaseDate:
          releaseDate != null ? DateTime.tryParse(releaseDate!) : null,
      genreIds: genreIds,
      video: video,
      mediaType: mediaType,
      popularity: popularity,
    );
  }

  /// Convert Movie entity to MovieModel
  factory MovieModel.fromEntity(Movie movie) {
    return MovieModel(
      id: movie.id,
      title: movie.title,
      overview: movie.overview,
      posterPath: movie.posterPath,
      backdropPath: movie.backdropPath,
      voteAverage: movie.voteAverage,
      releaseDate: movie.releaseDate?.toIso8601String(),
      genreIds: movie.genreIds,
      video: movie.video,
      mediaType: movie.mediaType,
      popularity: movie.popularity,
    );
  }
}
