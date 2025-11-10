import 'package:news_amira_route/models/category_model.dart';

abstract class HomeStates {}

class CategoryFragmentState extends HomeStates {}

class CategoryDetailsState extends HomeStates {
  CategoryModel category;
  CategoryDetailsState({required this.category});
}
