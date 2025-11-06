import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_amira_route/UI/home/category_details/news/cubit/news_states.dart';
import 'package:news_amira_route/data/repository/news/repository/news_repository.dart';
import 'package:news_amira_route/models/news_response_model.dart';

class NewsCubit extends Cubit<NewsState> {
  NewsRepository newsRepository;

  NewsCubit({required this.newsRepository}) : super(NewsLoadingState());

  // hold data , handle logic

  int page = 1;
  bool isLoading = false;
  ScrollController scrollController = ScrollController();
  List<Article> allArticles = [];

  void getNewsBySource({
    required String sourceId,
    bool loadMore = false,
  }) async {
    if (isLoading) return;
    try {
      // 1st time
      if (!loadMore) {
        isLoading = true;
        page = 1;
        allArticles = [];
        emit(NewsLoadingState());
        var response = await newsRepository.getNewsBySource(
          sourceId: sourceId,
          page: page,
        );
        // error
        if (response?.status == 'error') {
          emit(NewsErrorState(errorMessage: response!.message!));
        }
        // success
        else {
          allArticles.addAll(response!.articles!);
          emit(NewsSuccessState(newslist: allArticles));
          isLoading = false;
        }
      }
      // pagination
      else {
        isLoading = true;
        page++;

        var response = await newsRepository.getNewsBySource(
          sourceId: sourceId,
          page: page,
        );

        if (response != null &&
            response.articles != null &&
            response.articles!.isNotEmpty) {
          allArticles.addAll(response.articles!);
          emit(NewsSuccessState(newslist: allArticles));
          isLoading = false;
        } else {
          page--;
        }
      }
    } catch (e) {
      log(e.toString());
      emit(NewsErrorState(errorMessage: "Oops, something went wrong"));
    } finally {
      isLoading = false;
    }
  }
}
