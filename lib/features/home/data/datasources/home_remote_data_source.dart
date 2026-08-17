import 'package:injectable/injectable.dart';
import 'package:movies_hub/config/api/api_manager.dart';
import 'package:movies_hub/config/api/api_param.dart';
import 'package:movies_hub/config/api/end_points.dart';
import '../models/movie_model.dart';

abstract class HomeRemoteDataSource {
  /// page defaults to 1, limit defaults to 20 (per API docs).
  /// genre is optional — pass it to filter by category (e.g. "Action").
  Future<List<MovieModel>> getMovies({int page = 1, int limit = 20, String? genre});
}

@LazySingleton(as: HomeRemoteDataSource)
class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final ApiManager apiManager;

  HomeRemoteDataSourceImpl(this.apiManager);

  @override
  Future<List<MovieModel>> getMovies({int page = 1, int limit = 20, String? genre}) async {
    final response = await apiManager.get(
      EndPoints.listMovies,
      queryParameters: {
        ApiParam.page: page,
        ApiParam.limit: limit,
        ApiParam.sortBy: 'download_count', // roughly "trending/popular"
        if (genre != null && genre.isNotEmpty) ApiParam.genre: genre,
      },
    );

    // response.data is already a Map because Dio parses JSON automatically.
    return MovieModel.listFromResponse(response.data as Map<String, dynamic>);
  }
}
