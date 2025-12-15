import 'package:news_amira_route/api/http_api_manager.dart';
import 'package:news_amira_route/data/repositories/sources/data_sources/remote/sources_remote_data_source.dart';
import 'package:news_amira_route/data/models/source_response_model.dart';

class SourcesRemoteDataSourceHttpImpl implements SourcesRemoteDataSource {
  HttpApiManager apiManager;
  // constuctor injection
  SourcesRemoteDataSourceHttpImpl({required this.apiManager});
  @override
  Future<SourceResponseModel?> getSourcesByCategoryId({
    required String categoryId,
  }) {
    return apiManager.getSourcesByCategory(categoryId: categoryId);
  }
}
