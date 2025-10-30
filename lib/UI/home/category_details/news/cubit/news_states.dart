import 'package:news_amira_route/models/news_response_model.dart';

abstract class NewsState {}

class NewsLoadingState extends NewsState {}

class NewsErrorState extends NewsState {
  String errorMessage;
  NewsErrorState({required this.errorMessage});
}

class NewsSuccessState extends NewsState {
  List<Article> newslist;
  NewsSuccessState({required this.newslist});
}
