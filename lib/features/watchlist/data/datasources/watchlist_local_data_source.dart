import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import '../models/watchlist_movie_model.dart';

abstract class WatchlistLocalDataSource {
  Future<List<WatchlistMovieModel>> getWatchlist();
  Future<void> addMovie(WatchlistMovieModel movie);
  Future<void> removeMovie(int movieId);
  bool isInWatchlist(int movieId);
}

/// Box must be opened once in main.dart BEFORE the app starts:
///   await Hive.initFlutter();
///   await Hive.openBox('watchlist_box');
const String watchlistBoxName = 'watchlist_box';

@LazySingleton(as: WatchlistLocalDataSource)
class WatchlistLocalDataSourceImpl implements WatchlistLocalDataSource {
  Box get _box => Hive.box(watchlistBoxName);

  @override
  Future<List<WatchlistMovieModel>> getWatchlist() async {
    return _box.values
        .map((e) => WatchlistMovieModel.fromMap(e as Map))
        .toList();
  }

  @override
  Future<void> addMovie(WatchlistMovieModel movie) async {
    await _box.put(movie.id, movie.toMap());
  }

  @override
  Future<void> removeMovie(int movieId) async {
    await _box.delete(movieId);
  }

  @override
  bool isInWatchlist(int movieId) {
    return _box.containsKey(movieId);
  }
}
