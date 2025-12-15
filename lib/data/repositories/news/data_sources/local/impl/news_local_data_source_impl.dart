import 'package:hive/hive.dart';
import 'package:news_amira_route/data/repositories/news/data_sources/local/news_local_data_source.dart';
import 'package:news_amira_route/data/models/news_response_model.dart';

class NewsLocalDataSourceImpl implements NewsLocalDataSource {
  @override
  Future<NewsResponseModel?> getNewsBySource({
    required String sourceId,
    // required int page,
  }) async {
    var box = await Hive.openBox("News");
    return box.get(sourceId);
  }

  @override
  void saveNews({
    required NewsResponseModel response,
    required String sourceId,
  }) async {
    var box = await Hive.openBox("News");
    await box.put(sourceId, response);
    await box.close();
  }
}
