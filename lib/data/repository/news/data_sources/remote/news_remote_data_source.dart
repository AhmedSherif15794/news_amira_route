import 'package:news_amira_route/models/news_response_model.dart';

abstract class NewsRemoteDataSource {
  Future<NewsResponseModel?> getNewsBySource({
    required String sourceId,
    required int page,
  });
}
