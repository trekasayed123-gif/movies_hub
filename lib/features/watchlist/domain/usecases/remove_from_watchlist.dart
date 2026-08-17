import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../repositories/watchlist_repository.dart';

@injectable
class RemoveFromWatchlist implements UseCase<Unit, int> {
  final WatchlistRepository repository;

  RemoveFromWatchlist(this.repository);

  @override
  Future<Either<Failure, Unit>> call(int movieId) {
    return repository.removeMovie(movieId);
  }
}
