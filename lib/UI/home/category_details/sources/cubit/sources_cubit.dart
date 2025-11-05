import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_amira_route/UI/home/category_details/sources/cubit/sources_states.dart';
import 'package:news_amira_route/data/repository/sources/repository/sources_repository.dart';
import 'package:news_amira_route/models/source_response_model.dart';

class SourcesCubit extends Cubit<SourcesStates> {
  SourcesRepository sourcesRepository;
  // constructor injection
  SourcesCubit({required this.sourcesRepository}) : super(SourceLoadingState());

  // hold data - handle logic

  List<Source> allSourcesList = [];
  int sourceTapIndex = 0;
  void getSourcesByCategoryId({required String categoryId}) async {
    try {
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
      emit(SourceErrorState(errorMessage: "Oops, something went wrong"));
    }
  }

  void onSourceTap(int currentIndex) {
    emit(SourceLoadingState());
    sourceTapIndex = currentIndex;
    emit(SourceSuccessState(sourcesList: allSourcesList));
  }
}
