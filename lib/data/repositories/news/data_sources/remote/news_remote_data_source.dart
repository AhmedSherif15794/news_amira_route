import 'package:news_amira_route/data/models/news_response_model.dart';

abstract class NewsRemoteDataSource {
  Future<NewsResponseModel?> getNewsBySource({
    required String sourceId,
    required int page,
  });

  Future<NewsResponseModel?> getNewsByQuery({
    required String query,
    required int page,
  });
}
