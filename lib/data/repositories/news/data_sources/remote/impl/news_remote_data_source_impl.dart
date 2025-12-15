import 'package:news_amira_route/api/http_api_manager.dart';
import 'package:news_amira_route/data/repositories/news/data_sources/remote/news_remote_data_source.dart';
import 'package:news_amira_route/data/models/news_response_model.dart';

class NewsRemoteDataSourceHttpImpl implements NewsRemoteDataSource {
  HttpApiManager apiManager;
  NewsRemoteDataSourceHttpImpl({required this.apiManager});
  @override
  Future<NewsResponseModel?> getNewsBySource({
    required String sourceId,
    required int page,
  }) {
    return apiManager.getNewsBySource(sourceId: sourceId, page: page);
  }

  @override
  Future<NewsResponseModel?> getNewsByQuery({
    required String query,
    required int page,
  }) async {
    var response = await apiManager.getNewsByquery(page: page, query: query);
    return response;
  }
}
