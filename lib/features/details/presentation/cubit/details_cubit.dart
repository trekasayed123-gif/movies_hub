import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import '../../domain/usecases/get_movie_details.dart';
import 'details_state.dart';

@injectable
class DetailsCubit extends Cubit<DetailsState> {
  final GetMovieDetails getMovieDetails;

  DetailsCubit(this.getMovieDetails) : super(const DetailsInitial());

  Future<void> fetchDetails(int movieId) async {
    emit(const DetailsLoading());

    final result = await getMovieDetails(GetMovieDetailsParams(movieId));

    result.fold(
      (failure) => emit(DetailsError(failure.message)),
      (movie) => emit(DetailsLoaded(movie)),
    );
  }
}
