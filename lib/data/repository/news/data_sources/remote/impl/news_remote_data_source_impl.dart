import 'package:news_amira_route/Api/api_manager.dart';
import 'package:news_amira_route/data/repository/news/data_sources/remote/news_remote_data_source.dart';
import 'package:news_amira_route/models/news_response_model.dart';

class NewsRemoteDataSourceHttpImpl implements NewsRemoteDataSource {
  ApiManager apiManager;
  NewsRemoteDataSourceHttpImpl({required this.apiManager});
  @override
  Future<NewsResponseModel?> getNewsBySource({
    required String sourceId,
    required int page,
  }) {
    return apiManager.getNewsBySource(sourceId: sourceId, page: page);
  }
}
