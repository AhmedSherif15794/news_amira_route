import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_amira_route/UI/home/cubit/home_states.dart';
import 'package:news_amira_route/data/repositories/categories/repository/category_repository.dart';
import 'package:news_amira_route/data/repositories/news/repository/news_repository.dart';
import 'package:news_amira_route/data/repositories/sources/repository/sources_repository.dart';
import 'package:news_amira_route/data/models/category_model.dart';
import 'package:news_amira_route/data/models/news_response_model.dart';
import 'package:news_amira_route/data/models/source_response_model.dart';

class HomeViewModel extends Cubit<HomeStates> {
  CategoryRepository categoryRepository;
  SourcesRepository sourcesRepository;
  NewsRepository newsRepository;
  HomeViewModel({
    required this.categoryRepository,
    required this.sourcesRepository,
    required this.newsRepository,
  }) : super(CategoryFragmentState());

  // hold data , handle logic
  CategoryModel? category;
  List<Source> allSourcesList = [];
  int sourceTapIndex = 0;

  int newsPage = 1;
  bool isLoading = false;
  ScrollController scrollController = ScrollController();
  List<Article> allArticles = [];

  List<CategoryModel> getCategories(BuildContext context) {
    return categoryRepository.getCategories(context);
  }

  void onCategoryTap(CategoryModel selectedCategory) {
    category = selectedCategory;
    emit(CategoryDetailsState(category: selectedCategory));
  }

  void onHomeTap() {
    category = null;
    // sourceTapIndex = 0;
    emit(CategoryFragmentState());
  }

  void getSourcesByCategoryId({required String categoryId}) async {
    try {
      allSourcesList.clear();
      sourceTapIndex = 0;
      emit(SourceLoadingState());
      var response = await sourcesRepository.getSourcesByCategoryId(
        categoryId: categoryId,
      );
      // Error
      if (response?.status == 'error') {
        emit(SourceErrorState(errorMessage: response!.message!));
      }
      // Success
      else {
        allSourcesList = response!.sources!;
        emit(SourceSuccessState(sourcesList: allSourcesList));
      }
    } catch (e) {
      // Error
      log(e.toString());
      emit(
        SourceErrorState(
          errorMessage:
              // AppLocalizations.of(context)!.oops_something_went_wrong
              "Oops, something went wrong",
        ),
      );
    }
  }

  void onSourceTap(int currentIndex) {
    emit(SourceLoadingState());
    sourceTapIndex = currentIndex;
    allArticles.clear();
    newsPage = 1;
    isLoading = false;
    getNewsBySource(sourceId: allSourcesList[currentIndex].id!);
    emit(SourceSuccessState(sourcesList: allSourcesList));
  }

  void getNewsBySource({
    required String sourceId,
    bool loadMore = false,
  }) async {
    if (isLoading) return;
    try {
      // 1st time
      if (!loadMore) {
        isLoading = true;
        newsPage = 1;
        allArticles = [];
        emit(NewsLoadingState());
        var response = await newsRepository.getNewsBySource(
          sourceId: sourceId,
          page: newsPage,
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
        newsPage++;

        var response = await newsRepository.getNewsBySource(
          sourceId: sourceId,
          page: newsPage,
        );

        if (response != null &&
            response.articles != null &&
            response.articles!.isNotEmpty) {
          allArticles.addAll(response.articles!);
          emit(NewsSuccessState(newslist: allArticles));
          isLoading = false;
        } else {
          newsPage--;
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
