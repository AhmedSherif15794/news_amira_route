import 'package:hive/hive.dart';
import 'package:news_amira_route/data/repositories/sources/data_sources/local/sources_local_data_source.dart';
import 'package:news_amira_route/data/models/source_response_model.dart';

class SourcesLocalDataSourceImpl implements SourcesLocalDataSource {
  @override
  Future<SourceResponseModel?> getSourcesByCategoryId(String cateogryId) async {
    try {
      var box = await Hive.openBox("Sources");
      var response = box.get(cateogryId);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  @override
  void saveSources(SourceResponseModel? response, String cateogryId) async {
    var box = await Hive.openBox("Sources");

    await box.put(cateogryId, response);
    await box.close();
  }
}
