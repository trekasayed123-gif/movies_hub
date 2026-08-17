import '../../domain/entities/movie_detail_entity.dart';


class MovieDetailModel extends MovieDetailEntity {
  const MovieDetailModel({
    required super.id,
    required super.title,
    required super.titleEnglish,
    required super.titleLong,
    required super.year,
    required super.rating,
    required super.runtime,
    required super.genres,
    required super.descriptionFull,
    required super.ytTrailerCode,
    required super.language,
    required super.backgroundImage,
    required super.largeCoverImage,
  });

  factory MovieDetailModel.fromJson(Map<String, dynamic> json) {
    return MovieDetailModel(
      id: json['id'] as int? ?? 0,
      title: (json['title'] ?? '') as String,
      titleEnglish: (json['title_english'] ?? json['title'] ?? '') as String,
      titleLong: (json['title_long'] ?? json['title'] ?? '') as String,
      year: json['year'] as int? ?? 0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      runtime: json['runtime'] as int? ?? 0,
      genres: (json['genres'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      descriptionFull:
          (json['description_full'] ?? json['summary'] ?? '') as String,
      ytTrailerCode: json['yt_trailer_code'] as String?,
      language: (json['language'] ?? 'en') as String,
      backgroundImage: (json['background_image'] ?? '') as String,
      largeCoverImage: (json['large_cover_image'] ?? '') as String,
    );
  }


  static MovieDetailModel fromResponse(Map<String, dynamic> response) {
    final data = response['data'] as Map<String, dynamic>?;
    final movie = data?['movie'] as Map<String, dynamic>?;
    if (movie == null) {
      throw const FormatException('movie_details.json: "movie" field missing');
    }
    return MovieDetailModel.fromJson(movie);
  }
}
