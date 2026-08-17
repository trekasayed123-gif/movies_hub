import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../home/domain/entities/movie_entity.dart';
import '../repositories/search_repository.dart';

@injectable
class SearchMovies extends UseCase<List<MovieEntity>, String> {
  final SearchRepository repository;

  SearchMovies(this.repository);

  @override
  Future<Either<Failure, List<MovieEntity>>> call(String params) {
    return repository.searchMovies(params);
  }
}
