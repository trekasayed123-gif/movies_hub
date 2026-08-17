import 'package:equatable/equatable.dart';

/// Pure domain entity — no JSON, no Dio, nothing tied to TMDB's response shape.
/// Home / Search / Details / Watchlist screens should all talk to THIS class,
/// never to MovieModel directly. That way if the API response changes,
/// only movie_model.dart needs to change.
class MovieEntity extends Equatable {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String? backdropPath;
  final double voteAverage;
  final String releaseDate;
  final List<int> genreIds;

  const MovieEntity({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.voteAverage,
    required this.releaseDate,
    required this.genreIds,
  });

  /// Full poster image URL, ready to drop into Image.network / CachedNetworkImage.
  String get posterUrl => posterPath != null
      ? 'https://image.tmdb.org/t/p/w500$posterPath'
      : 'https://via.placeholder.com/500x750?text=No+Image';

  String get backdropUrl => backdropPath != null
      ? 'https://image.tmdb.org/t/p/original$backdropPath'
      : '';

  @override
  List<Object?> get props => [
        id,
        title,
        overview,
        posterPath,
        backdropPath,
        voteAverage,
        releaseDate,
        genreIds,
      ];
}
