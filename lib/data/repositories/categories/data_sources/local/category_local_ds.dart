import 'package:flutter/widgets.dart';
import 'package:news_amira_route/data/models/category_model.dart';

abstract class CategoryLocalDS {
  List<CategoryModel> getCategories(BuildContext context);
}
