import 'package:news_amira_route/models/news_response_model.dart';

abstract class NewsLocalDataSource {
  Future<NewsResponseModel?> getNewsBySource({
    required String sourceId,
    // required int page,
  });
  void saveNews({
    required NewsResponseModel response,
    required String sourceId,
  });
}
