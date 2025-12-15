import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:news_amira_route/data/repositories/news/data_sources/local/news_local_data_source.dart';
import 'package:news_amira_route/data/repositories/news/data_sources/remote/news_remote_data_source.dart';
import 'package:news_amira_route/data/repositories/news/repository/news_repository.dart';
import 'package:news_amira_route/data/models/news_response_model.dart';

class NewsRepositoryImpl implements NewsRepository {
  NewsRemoteDataSource newsRemoteDataSource;
  NewsLocalDataSource newsLocalDataSource;
  NewsRepositoryImpl({
    required this.newsRemoteDataSource,
    required this.newsLocalDataSource,
  });
  @override
  Future<NewsResponseModel?> getNewsBySource({
    required String sourceId,
    required int page,
  }) async {
    final List<ConnectivityResult> connectivityResult =
        await (Connectivity().checkConnectivity());
    // no internet => local
    if (connectivityResult.contains(ConnectivityResult.none)) {
      return newsLocalDataSource.getNewsBySource(
        sourceId: sourceId,
        // page: page,
      );
    }
    // internet => remote
    else {
      var response = await newsRemoteDataSource.getNewsBySource(
        sourceId: sourceId,
        page: page,
      );
      // Save the response
      newsLocalDataSource.saveNews(response: response!, sourceId: sourceId);

      return response;
    }
  }

  @override
  Future<NewsResponseModel?> getNewsByQuery({
    required String query,
    required int page,
  }) {
    // remote only
    return newsRemoteDataSource.getNewsByQuery(query: query, page: page);
  }
}
