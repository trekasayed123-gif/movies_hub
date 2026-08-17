import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/watchlist_movie_entity.dart';
import '../repositories/watchlist_repository.dart';

@injectable
class GetWatchlist implements UseCase<List<WatchlistMovieEntity>, NoParams> {
  final WatchlistRepository repository;

  GetWatchlist(this.repository);

  @override
  Future<Either<Failure, List<WatchlistMovieEntity>>> call(NoParams params) {
    return repository.getWatchlist();
  }
}
