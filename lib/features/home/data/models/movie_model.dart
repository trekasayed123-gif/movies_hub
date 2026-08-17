import '../../domain/entities/movie_entity.dart';

/// Matches the real shape returned by list_movies.json:
/// {
///   "status": "ok",
///   "status_message": "...",
///   "data": {
///     "movie_count": 123,
///     "limit": 20,
///     "page_number": 1,
///     "movies": [ { ...movie fields... } ]
///   }
/// }
class MovieModel extends MovieEntity {
  const MovieModel({
    required super.id,
    required super.title,
    required super.titleLong,
    required super.year,
    required super.rating,
    required super.runtime,
    required super.genres,
    required super.summary,
    required super.mediumCoverImage,
    required super.largeCoverImage,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      id: json['id'] as int? ?? 0,
      title: (json['title'] ?? '') as String,
      titleLong: (json['title_long'] ?? json['title'] ?? '') as String,
      year: json['year'] as int? ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      runtime: json['runtime'] as int? ?? 0,
      genres: (json['genres'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      summary: (json['summary'] ?? json['description_full'] ?? '') as String,
      mediumCoverImage: (json['medium_cover_image'] ?? '') as String,
      largeCoverImage: (json['large_cover_image'] ?? '') as String,
    );
  }

  /// Parses the FULL top-level response of list_movies.json
  /// (status / status_message / data.movies[])
  static List<MovieModel> listFromResponse(Map<String, dynamic> response) {
    final data = response['data'] as Map<String, dynamic>?;
    if (data == null) return [];
    final movies = data['movies'] as List<dynamic>?;
    if (movies == null) return [];
    return movies
        .map((e) => MovieModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// Total movie_count from data — useful for pagination later.
  static int totalCountFromResponse(Map<String, dynamic> response) {
    final data = response['data'] as Map<String, dynamic>?;
    return data?['movie_count'] as int? ?? 0;
  }
}
