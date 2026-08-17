import 'package:equatable/equatable.dart';


class MovieDetailEntity extends Equatable {
  final int id;
  final String title;
  final String titleEnglish;
  final String titleLong;
  final int year;
  final double rating;
  final int runtime;
  final List<String> genres;
  final String descriptionFull;
  final String? ytTrailerCode;
  final String language;
  final String backgroundImage;
  final String largeCoverImage;

  const MovieDetailEntity({
    required this.id,
    required this.title,
    required this.titleEnglish,
    required this.titleLong,
    required this.year,
    required this.rating,
    required this.runtime,
    required this.genres,
    required this.descriptionFull,
    required this.ytTrailerCode,
    required this.language,
    required this.backgroundImage,
    required this.largeCoverImage,
  });

  /// e.g. "2h 8m"
  String get runtimeFormatted {
    final hours = runtime ~/ 60;
    final minutes = runtime % 60;
    if (hours == 0) return '${minutes}m';
    return '${hours}h ${minutes}m';
  }

  String get youtubeTrailerUrl => ytTrailerCode != null && ytTrailerCode!.isNotEmpty
      ? 'https://www.youtube.com/watch?v=$ytTrailerCode'
      : '';

  @override
  List<Object?> get props => [
        id,
        title,
        titleEnglish,
        titleLong,
        year,
        rating,
        runtime,
        genres,
        descriptionFull,
        ytTrailerCode,
        language,
        backgroundImage,
        largeCoverImage,
      ];
}
