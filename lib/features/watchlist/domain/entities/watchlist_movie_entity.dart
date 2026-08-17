import 'package:equatable/equatable.dart';

/// Lightweight entity for a saved movie. Deliberately smaller than
/// MovieDetailEntity — the watchlist screen only needs enough to show a
/// card and navigate back into MovieDetailsScreen(movieId: id) for the rest.
class WatchlistMovieEntity extends Equatable {
  final int id;
  final String title;
  final String posterUrl;
  final double rating;
  final int year;

  const WatchlistMovieEntity({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.rating,
    required this.year,
  });

  @override
  List<Object?> get props => [id, title, posterUrl, rating, year];
}
