import 'package:flutter/widgets.dart';
import 'package:news_amira_route/data/repositories/categories/data_sources/local/category_local_ds.dart';
import 'package:news_amira_route/data/repositories/categories/data_sources/local/impl/category_local_ds_impl.dart';
import 'package:news_amira_route/data/repositories/categories/repository/category_repository.dart';
import 'package:news_amira_route/data/models/category_model.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  CategoryLocalDS categoryLocalDS;
  CategoryRepositoryImpl({required this.categoryLocalDS});
  @override
  List<CategoryModel> getCategories(BuildContext context) {
    return CategoryLocalDSImpl().getCategories(context);
  }
}
