class ApiConstants {
  ApiConstants._();

  static const String apiKey = 'YOUR_TMDB_API_KEY';

  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/w500';
  static const String backdropBaseUrl = 'https://image.tmdb.org/t/p/original';

  // Endpoints
  static const String trending = '/trending/movie/day';
  static const String popular = '/movie/popular';
  static const String topRated = '/movie/top_rated';
  static const String nowPlaying = '/movie/now_playing';
  static const String search = '/search/movie';
  static String movieDetails(int id) => '/movie/$id';
  static String movieVideos(int id) => '/movie/$id/videos';
  static String movieCredits(int id) => '/movie/$id/credits';

  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}
