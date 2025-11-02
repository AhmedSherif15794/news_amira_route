import 'package:news_amira_route/data/repository/news/data_sources/remote/news_remote_data_source.dart';
import 'package:news_amira_route/data/repository/news/repository/news_repository.dart';
import 'package:news_amira_route/models/news_response_model.dart';

class NewsRepositoryImpl implements NewsRepository {
  NewsRemoteDataSource newsRemoteDataSource;
  NewsRepositoryImpl({required this.newsRemoteDataSource});
  @override
  Future<NewsResponseModel?> getNewsBySource({
    required String sourceId,
    required int page,
  }) {
    return newsRemoteDataSource.getNewsBySource(sourceId: sourceId, page: page);
  }
}
