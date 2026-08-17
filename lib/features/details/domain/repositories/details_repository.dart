import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/movie_detail_entity.dart';

abstract class DetailsRepository {
  Future<Either<Failure, MovieDetailEntity>> getMovieDetails(int movieId);
}
