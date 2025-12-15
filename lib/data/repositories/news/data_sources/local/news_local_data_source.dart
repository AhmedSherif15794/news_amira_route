import 'package:news_amira_route/data/models/news_response_model.dart';

abstract class NewsLocalDataSource {
  Future<NewsResponseModel?> getNewsBySource({required String sourceId});

  void saveNews({
    required NewsResponseModel response,
    required String sourceId,
  });
}
