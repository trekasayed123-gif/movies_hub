import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/movie_entity.dart';

/// EXAMPLE contract — each teammate should define ONE method here per
/// use case they own, then implement it in a MoviesRepositoryImpl in the
/// data layer. This keeps everyone's Cubit talking to abstractions only.
///
/// e.g.
///   Home owner   -> getTrendingMovies()
///   Search owner -> searchMovies(query)
///   Details owner-> getMovieDetails(id)
abstract class MoviesRepository {
  Future<Either<Failure, List<MovieEntity>>> getTrendingMovies();
  Future<Either<Failure, List<MovieEntity>>> searchMovies(String query);
  Future<Either<Failure, MovieEntity>> getMovieDetails(int id);
}
