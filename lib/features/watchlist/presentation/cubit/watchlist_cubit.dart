import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/entities/watchlist_movie_entity.dart';
import '../../domain/repositories/watchlist_repository.dart';
import '../../domain/usecases/add_to_watchlist.dart';
import '../../domain/usecases/get_watchlist.dart';
import '../../domain/usecases/remove_from_watchlist.dart';
import 'watchlist_state.dart';

@injectable
class WatchlistCubit extends Cubit<WatchlistState> {
  final GetWatchlist getWatchlist;
  final AddToWatchlist addToWatchlist;
  final RemoveFromWatchlist removeFromWatchlist;
  final WatchlistRepository repository; // for the synchronous isInWatchlist check

  WatchlistCubit(
    this.getWatchlist,
    this.addToWatchlist,
    this.removeFromWatchlist,
    this.repository,
  ) : super(const WatchlistInitial());

  Future<void> fetchWatchlist() async {
    emit(const WatchlistLoading());
    final result = await getWatchlist(NoParams());
    result.fold(
      (failure) => emit(WatchlistError(failure.message)),
      (movies) => emit(WatchlistLoaded(movies)),
    );
  }

  Future<void> add(WatchlistMovieEntity movie) async {
    final result = await addToWatchlist(movie);
    result.fold(
      (failure) => emit(WatchlistError(failure.message)),
      (_) => fetchWatchlist(), // refresh list after adding
    );
  }

  Future<void> remove(int movieId) async {
    final result = await removeFromWatchlist(movieId);
    result.fold(
      (failure) => emit(WatchlistError(failure.message)),
      (_) => fetchWatchlist(), // refresh list after removing
    );
  }

  bool isInWatchlist(int movieId) => repository.isInWatchlist(movieId);
}
