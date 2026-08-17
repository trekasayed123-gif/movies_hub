import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/movie_detail_entity.dart';
import '../repositories/details_repository.dart';

@injectable
class GetMovieDetails implements UseCase<MovieDetailEntity, GetMovieDetailsParams> {
  final DetailsRepository repository;

  GetMovieDetails(this.repository);

  @override
  Future<Either<Failure, MovieDetailEntity>> call(GetMovieDetailsParams params) {
    return repository.getMovieDetails(params.movieId);
  }
}

class GetMovieDetailsParams extends Equatable {
  final int movieId;

  const GetMovieDetailsParams(this.movieId);

  @override
  List<Object?> get props => [movieId];
}
