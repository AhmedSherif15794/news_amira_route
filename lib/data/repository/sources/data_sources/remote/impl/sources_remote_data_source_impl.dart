import 'package:news_amira_route/Api/api_manager.dart';
import 'package:news_amira_route/data/repository/sources/data_sources/remote/sources_remote_data_source.dart';
import 'package:news_amira_route/models/source_response_model.dart';

class SourcesRemoteDataSourceHttpImpl implements SourcesRemoteDataSource {
  ApiManager apiManager;
  // constuctor injection
  SourcesRemoteDataSourceHttpImpl({required this.apiManager});
  @override
  Future<SourceResponseModel?> getSourcesByCategoryId({
    required String categoryId,
  }) {
    return apiManager.getSourcesByCategory(categoryId: categoryId);
  }
}

// another way to implement
class SourcesRemoteDataSourceDioImpl implements SourcesRemoteDataSource {
  @override
  Future<SourceResponseModel?> getSourcesByCategoryId({
    required String categoryId,
  }) {
    // implement by Dio
    throw UnimplementedError();
  }

  //
}
