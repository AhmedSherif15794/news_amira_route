import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_amira_route/Api/api_manager.dart';
import 'package:news_amira_route/UI/home/category_details/sources/cubit/sources_states.dart';

class SourcesCubit extends Cubit<SourcesStates> {
  SourcesCubit() : super(SourceLoadingState());

  // hold data - handle logic

  // List<Source>? sourcesList;
  // String? errorMessage;

  void getSourcesByCategoryId({required String categoryId}) async {
    try {
      emit(SourceLoadingState());
      var response = await ApiManager.getSourcesByCategory(
        categoryId: categoryId,
      );
      // Error
      if (response?.status == 'error') {
        emit(SourceErrorState(errorMessage: response!.message!));
      }
      // Success
      else {
        emit(SourceSuccessState(sourcesList: response!.sources!));
      }
    } catch (e) {
      // Error
      emit(SourceErrorState(errorMessage: e.toString()));
    }
  }
}
