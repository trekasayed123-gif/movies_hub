class ApiParam {
  ApiParam._();

  // list_movies.json query params
  static const String limit = "limit"; // 1-50, default 20
  static const String page = "page"; // default 1
  static const String quality = "quality"; // 480p,720p,1080p,1080p.x265,2160p,3D
  static const String minimumRating = "minimum_rating"; // 0-9, default 0
  static const String queryTerm = "query_term"; // search text
  static const String genre = "genre";
  static const String sortBy = "sort_by"; // title, year, rating, download_count...

  // movie_details.json / movie_suggestions.json
  static const String movieId = "movie_id";
  static const String withImages = "with_images";
  static const String withCast = "with_cast";
}
