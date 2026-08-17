import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/watchlist_movie_entity.dart';

abstract class WatchlistRepository {
  Future<Either<Failure, List<WatchlistMovieEntity>>> getWatchlist();
  Future<Either<Failure, Unit>> addMovie(WatchlistMovieEntity movie);
  Future<Either<Failure, Unit>> removeMovie(int movieId);
  bool isInWatchlist(int movieId);
}
