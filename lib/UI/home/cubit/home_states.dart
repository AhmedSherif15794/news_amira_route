import 'package:news_amira_route/data/models/category_model.dart';
import 'package:news_amira_route/data/models/news_response_model.dart';
import 'package:news_amira_route/data/models/source_response_model.dart';

abstract class HomeStates {}

class CategoryFragmentState extends HomeStates {}

class CategoryDetailsState extends HomeStates {
  CategoryModel category;
  CategoryDetailsState({required this.category});
}

class SourcesStates extends HomeStates {}

class SourceLoadingState extends SourcesStates {}

class SourceErrorState extends SourcesStates {
  String errorMessage;
  SourceErrorState({required this.errorMessage});
}

class SourceSuccessState extends SourcesStates {
  List<Source> sourcesList;
  SourceSuccessState({required this.sourcesList});
}

class NewsStates extends HomeStates {}

class NewsLoadingState extends NewsStates {}

class NewsErrorState extends NewsStates {
  String errorMessage;
  NewsErrorState({required this.errorMessage});
}

class NewsSuccessState extends NewsStates {
  List<Article> newslist;
  NewsSuccessState({required this.newslist});
}
