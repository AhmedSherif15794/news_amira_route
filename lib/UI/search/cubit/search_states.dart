import 'package:news_amira_route/data/models/news_response_model.dart';

abstract class SearchStates {}

class SearchInitialState extends SearchStates {
  String initialMessage;
  SearchInitialState({required this.initialMessage});
}

class SearchLodingState extends SearchStates {}

class SearchErrorState extends SearchStates {
  String errorMessage;
  SearchErrorState({required this.errorMessage});
}

class SearchSuccessState extends SearchStates {
  List<Article> newsList;
  SearchSuccessState({required this.newsList});
}

class SearchNoMoreDataState extends SearchStates {
  String noMoreData;
  SearchNoMoreDataState({required this.noMoreData});
}
