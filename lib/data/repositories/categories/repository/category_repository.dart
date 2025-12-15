import 'package:flutter/widgets.dart';
import 'package:news_amira_route/data/models/category_model.dart';

abstract class CategoryRepository {
  List<CategoryModel> getCategories(BuildContext context);
}
