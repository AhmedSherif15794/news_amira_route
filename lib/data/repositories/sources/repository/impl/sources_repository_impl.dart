// concrete
import 'package:news_amira_route/data/repositories/sources/data_sources/local/sources_local_data_source.dart';
import 'package:news_amira_route/data/repositories/sources/data_sources/remote/sources_remote_data_source.dart';
import 'package:news_amira_route/data/repositories/sources/repository/sources_repository.dart';
import 'package:news_amira_route/data/models/source_response_model.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class SourcesRepositoryImpl implements SourcesRepository {
  SourcesRemoteDataSource remoteDataSource;
  SourcesLocalDataSource localDataSource;
  SourcesRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  @override
  Future<SourceResponseModel?> getSourcesByCategoryId({
    required String categoryId,
  }) async {
    // no internet  => local
    final List<ConnectivityResult> connectivityResult =
        await (Connectivity().checkConnectivity());

    if (connectivityResult.contains(ConnectivityResult.none)) {
      // no internet  => local
      return localDataSource.getSourcesByCategoryId(categoryId);
    } else {
      // internet     => remote
      var response = await remoteDataSource.getSourcesByCategoryId(
        categoryId: categoryId,
      );
      // save the sources
      localDataSource.saveSources(response, categoryId);
      return response;
    }
  }
}
