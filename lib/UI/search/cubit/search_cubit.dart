import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_amira_route/UI/search/cubit/search_states.dart';
import 'package:news_amira_route/data/repositories/news/repository/news_repository.dart';
import 'package:news_amira_route/data/models/news_response_model.dart';

class SearchCubit extends Cubit<SearchStates> {
  NewsRepository newsRepository;
  SearchCubit({required this.newsRepository})
    : super(SearchInitialState(initialMessage: "Search for any news "));

  // Hold data , Handle logic
  List<Article> articles = [];
  int page = 1;
  bool isLoading = false;
  TextEditingController searchController = TextEditingController();
  ScrollController scrollController = ScrollController();

  void getNewsByQuery({required String query, bool loadMore = false}) async {
    if (!loadMore) {
      articles = [];
      page = 1;
      emit(SearchLodingState());
      try {
        var response = await newsRepository.getNewsByQuery(
          query: query,
          page: page,
        );
        articles.addAll(response?.articles ?? []);
        emit(SearchSuccessState(newsList: articles));
      } catch (e) {
        log(e.toString());
        emit(SearchErrorState(errorMessage: "Oops, something went wrong"));
      }
    } else {
      isLoading = true;
      emit(SearchSuccessState(newsList: articles));
      page++;
      try {
        var response = await newsRepository.getNewsByQuery(
          query: query,
          page: page,
        );
        if (response!.articles!.isEmpty) {
          isLoading = false;
          return;
        }
        articles.addAll(response.articles ?? []);
        emit(SearchSuccessState(newsList: articles));
      } catch (e) {
        log(e.toString());
        emit(SearchErrorState(errorMessage: "Oops, something went wrong"));
        page--;
      } finally {
        isLoading = false;
      }
    }
  }
}
