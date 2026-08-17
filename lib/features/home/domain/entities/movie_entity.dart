import 'package:equatable/equatable.dart';

/// Pure domain entity. All screens (Home/Search/Details/Watchlist) should
/// depend on THIS class, never on MovieModel directly.
class MovieEntity extends Equatable {
  final int id;
  final String title;
  final String titleLong;
  final int year;
  final double rating;
  final int runtime;
  final List<String> genres;
  final String summary;
  final String mediumCoverImage;
  final String largeCoverImage;

  const MovieEntity({
    required this.id,
    required this.title,
    required this.titleLong,
    required this.year,
    required this.rating,
    required this.runtime,
    required this.genres,
    required this.summary,
    required this.mediumCoverImage,
    required this.largeCoverImage,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        titleLong,
        year,
        rating,
        runtime,
        genres,
        summary,
        mediumCoverImage,
        largeCoverImage,
      ];
}
