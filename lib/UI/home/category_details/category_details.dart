import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/UI/home/category_details/news/news_widget.dart';
import 'package:news_amira_route/UI/home/category_details/sources/sources_tab_widget.dart';
import 'package:news_amira_route/UI/home/cubit/home_states.dart';
import 'package:news_amira_route/UI/home/cubit/home_view_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CategoryDetails extends StatefulWidget {
  const CategoryDetails({super.key});
  // final CategoryModel categoryModel;
  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  late HomeViewModel homeViewModel;
  @override
  void initState() {
    homeViewModel = BlocProvider.of<HomeViewModel>(context);
    homeViewModel.getSourcesByCategoryId(
      categoryId: homeViewModel.currentCategory!.id,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),

      child: BlocBuilder<HomeViewModel, HomeStates>(
        buildWhen: (previous, current) {
          if (current is SourcesStates) {
            return true;
          }
          return false;
        },
        builder: (context, state) {
          // loading
          if (state is SourceLoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          // error
          else if (state is SourceErrorState) {
            return Column(
              spacing: 22.h,
              children: [
                Center(
                  child: Text(
                    state.errorMessage == "Oops, something went wrong"
                        ? AppLocalizations.of(
                          context,
                        )!.oops_something_went_wrong
                        : state.errorMessage,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),

                ElevatedButton(
                  onPressed: () {
                    homeViewModel.getSourcesByCategoryId(
                      categoryId: homeViewModel.currentCategory!.id,
                    );
                  },
                  child: Text(AppLocalizations.of(context)!.try_again),
                ),
              ],
            );
          }
          // success
          else if (state is SourceSuccessState) {
            return RefreshIndicator(
              onRefresh: () async {
                homeViewModel.getNewsBySource(
                  sourceId: state.sourcesList[homeViewModel.sourceTapIndex].id!,
                );
              },
              backgroundColor: Theme.of(context).primaryColor,
              color: Theme.of(context).scaffoldBackgroundColor,

              child: Column(
                children: [
                  // Source tabs
                  SourcesTabWidget(
                    currentTabIndex: homeViewModel.sourceTapIndex,
                    sources: state.sourcesList,
                    onTap: homeViewModel.onSourceTap,
                  ),
                  // news
                  Expanded(
                    child: NewsWidget(
                      source: state.sourcesList[homeViewModel.sourceTapIndex],
                    ),
                  ),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}
