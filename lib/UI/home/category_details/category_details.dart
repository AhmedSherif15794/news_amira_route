import 'package:flutter/material.dart';
import 'package:news_amira_route/UI/home/category_details/sources/sources_widget.dart';
import 'package:news_amira_route/models/category_model.dart';

class CategoryDetails extends StatelessWidget {
  const CategoryDetails({super.key, required this.categoryModel});
  final CategoryModel categoryModel;
  @override
  Widget build(BuildContext context) {
    return SourcesWidget(categoryModel: categoryModel);
  }
}
