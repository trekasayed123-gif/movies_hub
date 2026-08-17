// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import 'config/api/api_manager.dart' as _i727;
import 'core/network/network_info.dart' as _i75;
import 'features/details/data/datasources/details_remote_data_source.dart'
    as _i451;
import 'features/details/data/repositories/details_repository_impl.dart'
    as _i515;
import 'features/details/domain/repositories/details_repository.dart' as _i986;
import 'features/details/domain/usecases/get_movie_details.dart' as _i808;
import 'features/details/presentation/cubit/details_cubit.dart' as _i487;
import 'features/home/data/datasources/home_remote_data_source.dart' as _i359;
import 'features/home/data/repositories/home_repository_impl.dart' as _i689;
import 'features/home/domain/repositories/home_repository.dart' as _i649;
import 'features/home/domain/usecases/get_movies.dart' as _i603;
import 'features/home/presentation/cubit/home_cubit.dart' as _i403;
import 'features/search/data/datasources/search_remote_data_source.dart'
    as _i1053;
import 'features/search/data/repositories/search_repository_impl.dart' as _i967;
import 'features/search/domain/repositories/search_repository.dart' as _i246;
import 'features/search/domain/usecases/search_movies.dart' as _i968;
import 'features/search/presentation/cubit/search_cubit.dart' as _i908;
import 'features/watchlist/data/datasources/watchlist_local_data_source.dart'
    as _i1041;
import 'features/watchlist/data/repositories/watchlist_repository_impl.dart'
    as _i334;
import 'features/watchlist/domain/repositories/watchlist_repository.dart'
    as _i758;
import 'features/watchlist/domain/usecases/add_to_watchlist.dart' as _i780;
import 'features/watchlist/domain/usecases/get_watchlist.dart' as _i538;
import 'features/watchlist/domain/usecases/remove_from_watchlist.dart' as _i65;
import 'features/watchlist/presentation/cubit/watchlist_cubit.dart' as _i296;

// initializes the registration of main-scope dependencies inside of GetIt
_i174.GetIt $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  gh.lazySingleton<_i727.ApiManager>(() => _i727.ApiManager());
  gh.lazySingleton<_i1041.WatchlistLocalDataSource>(
    () => _i1041.WatchlistLocalDataSourceImpl(),
  );
  gh.lazySingleton<_i359.HomeRemoteDataSource>(
    () => _i359.HomeRemoteDataSourceImpl(gh<_i727.ApiManager>()),
  );
  gh.lazySingleton<_i451.DetailsRemoteDataSource>(
    () => _i451.DetailsRemoteDataSourceImpl(gh<_i727.ApiManager>()),
  );
  gh.lazySingleton<_i986.DetailsRepository>(
    () => _i515.DetailsRepositoryImpl(
      gh<_i451.DetailsRemoteDataSource>(),
      gh<_i75.NetworkInfo>(),
    ),
  );
  gh.lazySingleton<_i1053.SearchRemoteDataSource>(
    () => _i1053.SearchRemoteDataSourceImpl(gh<_i727.ApiManager>()),
  );
  gh.lazySingleton<_i758.WatchlistRepository>(
    () => _i334.WatchlistRepositoryImpl(gh<_i1041.WatchlistLocalDataSource>()),
  );
  gh.lazySingleton<_i649.HomeRepository>(
    () => _i689.HomeRepositoryImpl(
      gh<_i359.HomeRemoteDataSource>(),
      gh<_i75.NetworkInfo>(),
    ),
  );
  gh.lazySingleton<_i246.SearchRepository>(
    () => _i967.SearchRepositoryImpl(
      gh<_i1053.SearchRemoteDataSource>(),
      gh<_i75.NetworkInfo>(),
    ),
  );
  gh.factory<_i808.GetMovieDetails>(
    () => _i808.GetMovieDetails(gh<_i986.DetailsRepository>()),
  );
  gh.factory<_i780.AddToWatchlist>(
    () => _i780.AddToWatchlist(gh<_i758.WatchlistRepository>()),
  );
  gh.factory<_i538.GetWatchlist>(
    () => _i538.GetWatchlist(gh<_i758.WatchlistRepository>()),
  );
  gh.factory<_i65.RemoveFromWatchlist>(
    () => _i65.RemoveFromWatchlist(gh<_i758.WatchlistRepository>()),
  );
  gh.factory<_i603.GetMovies>(
    () => _i603.GetMovies(gh<_i649.HomeRepository>()),
  );
  gh.factory<_i968.SearchMovies>(
    () => _i968.SearchMovies(gh<_i246.SearchRepository>()),
  );
  gh.factory<_i908.SearchCubit>(
    () => _i908.SearchCubit(gh<_i968.SearchMovies>()),
  );
  gh.factory<_i487.DetailsCubit>(
    () => _i487.DetailsCubit(gh<_i808.GetMovieDetails>()),
  );
  gh.factory<_i296.WatchlistCubit>(
    () => _i296.WatchlistCubit(
      gh<_i538.GetWatchlist>(),
      gh<_i780.AddToWatchlist>(),
      gh<_i65.RemoveFromWatchlist>(),
      gh<_i758.WatchlistRepository>(),
    ),
  );
  gh.factory<_i403.HomeCubit>(() => _i403.HomeCubit(gh<_i603.GetMovies>()));
  return getIt;
}
