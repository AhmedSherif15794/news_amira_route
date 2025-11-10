import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_amira_route/UI/home/cubit/home_states.dart';
import 'package:news_amira_route/data/categories/repository/category_repository.dart';
import 'package:news_amira_route/di/di.dart';
import 'package:news_amira_route/models/category_model.dart';

class HomeViewModel extends Cubit<HomeStates> {
  CategoryRepository categoryRepository = injectCategoryRepositry();
  HomeViewModel() : super(CategoryFragmentState());

  // hold data , handle logic
  CategoryModel? category;

  List<CategoryModel> getCategories(BuildContext context) {
    return categoryRepository.getCategories(context);
  }

  void onCategoryTap(CategoryModel selectedCategory) {
    category = selectedCategory;
    emit(CategoryDetailsState(category: selectedCategory));
  }

  void onHomeTap() {
    category = null;
    emit(CategoryFragmentState());
  }
}
