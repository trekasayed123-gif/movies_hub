import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/usecases/get_movies.dart';
import 'home_state.dart';

@injectable
class HomeCubit extends Cubit<HomeState> {
  final GetMovies getMovies;

  HomeCubit(this.getMovies) : super(const HomeInitial());

  Future<void> fetchMovies({int page = 1, String? genre}) async {
    emit(const HomeLoading());

    final result = await getMovies(GetMoviesParams(page: page, genre: genre));

    result.fold(
      (failure) => emit(HomeError(failure.message)),
      (movies) => emit(HomeLoaded(movies)),
    );
  }
}
