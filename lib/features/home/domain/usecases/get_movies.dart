import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/movie_entity.dart';
import '../repositories/home_repository.dart';

@injectable
class GetMovies implements UseCase<List<MovieEntity>, GetMoviesParams> {
  final HomeRepository repository;

  GetMovies(this.repository);

  @override
  Future<Either<Failure, List<MovieEntity>>> call(GetMoviesParams params) {
    return repository.getMovies(page: params.page, limit: params.limit, genre: params.genre);
  }
}

class GetMoviesParams extends Equatable {
  final int page;
  final int limit;
  final String? genre;

  const GetMoviesParams({this.page = 1, this.limit = 20, this.genre});

  @override
  List<Object?> get props => [page, limit, genre];
}
