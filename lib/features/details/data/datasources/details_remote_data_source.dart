import 'package:injectable/injectable.dart';
import 'package:movies_hub/config/api/api_manager.dart';
import 'package:movies_hub/config/api/api_param.dart';
import 'package:movies_hub/config/api/end_points.dart';
import '../models/movie_detail_model.dart';

abstract class DetailsRemoteDataSource {
  Future<MovieDetailModel> getMovieDetails(int movieId);
}

@LazySingleton(as: DetailsRemoteDataSource)
class DetailsRemoteDataSourceImpl implements DetailsRemoteDataSource {
  final ApiManager apiManager;

  DetailsRemoteDataSourceImpl(this.apiManager);

  @override
  Future<MovieDetailModel> getMovieDetails(int movieId) async {
    final response = await apiManager.get(
      EndPoints.movieDetails,
      queryParameters: {
        ApiParam.movieId: movieId,
      },
    );

    return MovieDetailModel.fromResponse(response.data as Map<String, dynamic>);
  }
}
