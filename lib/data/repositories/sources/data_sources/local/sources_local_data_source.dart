import 'package:news_amira_route/data/models/source_response_model.dart';

abstract class SourcesLocalDataSource {
  Future<SourceResponseModel?> getSourcesByCategoryId(String cateogryId);

  void saveSources(SourceResponseModel? response, String cateogryId);
}
