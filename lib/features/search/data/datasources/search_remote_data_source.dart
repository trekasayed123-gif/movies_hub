import 'package:injectable/injectable.dart';
import 'package:movies_hub/config/api/api_manager.dart';
import 'package:movies_hub/config/api/api_param.dart';
import 'package:movies_hub/config/api/end_points.dart';
import '../../../home/data/models/movie_model.dart';

abstract class SearchRemoteDataSource {
  Future<List<MovieModel>> searchMovies(String query);
}

@LazySingleton(as: SearchRemoteDataSource)
class SearchRemoteDataSourceImpl implements SearchRemoteDataSource {
  final ApiManager apiManager;

  SearchRemoteDataSourceImpl(this.apiManager);

  @override
  Future<List<MovieModel>> searchMovies(String query) async {
    final response = await apiManager.get(
      EndPoints.listMovies,
      queryParameters: {
        ApiParam.queryTerm: query,
        ApiParam.sortBy: 'download_count',
      },
    );

    return MovieModel.listFromResponse(response.data as Map<String, dynamic>);
  }
}
