import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/watchlist_movie_entity.dart';
import '../repositories/watchlist_repository.dart';

@injectable
class AddToWatchlist implements UseCase<Unit, WatchlistMovieEntity> {
  final WatchlistRepository repository;

  AddToWatchlist(this.repository);

  @override
  Future<Either<Failure, Unit>> call(WatchlistMovieEntity params) {
    return repository.addMovie(params);
  }
}
