import 'package:equatable/equatable.dart';
import '../../domain/entities/movie_detail_entity.dart';

abstract class DetailsState extends Equatable {
  const DetailsState();

  @override
  List<Object?> get props => [];
}

class DetailsInitial extends DetailsState {
  const DetailsInitial();
}

class DetailsLoading extends DetailsState {
  const DetailsLoading();
}

class DetailsLoaded extends DetailsState {
  final MovieDetailEntity movie;

  const DetailsLoaded(this.movie);

  @override
  List<Object?> get props => [movie];
}

class DetailsError extends DetailsState {
  final String message;

  const DetailsError(this.message);

  @override
  List<Object?> get props => [message];
}
