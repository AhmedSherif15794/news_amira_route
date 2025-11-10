// the Repository Interfac
import 'package:news_amira_route/models/source_response_model.dart';

abstract class SourcesRepository {
  Future<SourceResponseModel?> getSourcesByCategoryId({
    required String categoryId,
  });
}
