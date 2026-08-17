import '../../../details/domain/entities/movie_detail_entity.dart';
import '../../../home/domain/entities/movie_entity.dart';
import '../../domain/entities/watchlist_movie_entity.dart';

/// We store plain Map<String, dynamic> in Hive (no code-gen adapter needed —
/// keeps this feature independent of build_runner timing issues).
class WatchlistMovieModel extends WatchlistMovieEntity {
  const WatchlistMovieModel({
    required super.id,
    required super.title,
    required super.posterUrl,
    required super.rating,
    required super.year,
  });

  factory WatchlistMovieModel.fromMap(Map<dynamic, dynamic> map) {
    return WatchlistMovieModel(
      id: map['id'] as int,
      title: map['title'] as String? ?? '',
      posterUrl: map['posterUrl'] as String? ?? '',
      rating: (map['rating'] as num?)?.toDouble() ?? 0.0,
      year: map['year'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'posterUrl': posterUrl,
      'rating': rating,
      'year': year,
    };
  }

  /// Add-to-watchlist from the Home grid (MovieEntity).
  factory WatchlistMovieModel.fromMovieEntity(MovieEntity movie) {
    return WatchlistMovieModel(
      id: movie.id,
      title: movie.title,
      posterUrl: movie.mediumCoverImage,
      rating: movie.rating,
      year: movie.year,
    );
  }

  /// Add-to-watchlist from the Details screen (MovieDetailEntity).
  factory WatchlistMovieModel.fromMovieDetailEntity(MovieDetailEntity movie) {
    return WatchlistMovieModel(
      id: movie.id,
      title: movie.title,
      posterUrl: movie.largeCoverImage,
      rating: movie.rating,
      year: movie.year,
    );
  }
}
