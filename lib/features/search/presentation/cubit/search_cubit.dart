import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/usecases/search_movies.dart';
import 'search_state.dart';

@injectable
class SearchCubit extends Cubit<SearchState> {
  final SearchMovies searchMovies;

  SearchCubit(this.searchMovies) : super(const SearchInitial());

  Future<void> search(String query) async {
    if (query.isEmpty) {
      emit(const SearchInitial());
      return;
    }

    emit(const SearchLoading());
    final result = await searchMovies(query);
    result.fold(
      (failure) => emit(SearchError(failure.message)),
      (movies) => emit(SearchLoaded(movies)),
    );
  }

  void clearSearch() {
    emit(const SearchInitial());
  }
}
