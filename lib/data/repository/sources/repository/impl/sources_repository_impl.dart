// concrete
import 'package:news_amira_route/data/repository/sources/data_sources/remote/sources_remote_data_source.dart';
import 'package:news_amira_route/data/repository/sources/repository/sources_repository.dart';
import 'package:news_amira_route/models/source_response_model.dart';

class SourcesRepositoryImpl implements SourcesRepository {
  SourcesRemoteDataSource remoteDataSource;
  SourcesRepositoryImpl({required this.remoteDataSource});
  @override
  Future<SourceResponseModel?> getSourcesByCategoryId({
    required String categoryId,
  }) {
    return remoteDataSource.getSourcesByCategoryId(categoryId: categoryId);
  }
}
