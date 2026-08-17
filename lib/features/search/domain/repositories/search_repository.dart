import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/movie_entity.dart';

abstract class SearchRepository {
  Future<Either<Failure, List<MovieEntity>>> searchMovies(String query);
}
