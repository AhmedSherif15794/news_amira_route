// interface for remote data source
import 'package:news_amira_route/data/models/source_response_model.dart';

abstract class SourcesRemoteDataSource {
  Future<SourceResponseModel?> getSourcesByCategoryId({
    required String categoryId,
  });
}
