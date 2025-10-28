import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/UI/home/category_details/news/news_widget.dart';
import 'package:news_amira_route/UI/home/category_details/sources/cubit/sources_cubit.dart';
import 'package:news_amira_route/UI/home/category_details/sources/cubit/sources_states.dart';
import 'package:news_amira_route/UI/home/category_details/sources/widgets/sources_tab_widget.dart';
import 'package:news_amira_route/models/category_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SourcesWidget extends StatefulWidget {
  const SourcesWidget({super.key, required this.categoryModel});
  final CategoryModel categoryModel;
  @override
  State<SourcesWidget> createState() => _SourcesWidgetState();
}

class _SourcesWidgetState extends State<SourcesWidget> {
  int currentTabIndex = 0;
  SourcesCubit viewModel = SourcesCubit();

  @override
  void initState() {
    viewModel.getSourcesByCategoryId(categoryId: widget.categoryModel.id);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),

      child: BlocBuilder<SourcesCubit, SourcesStates>(
        bloc: viewModel,
        builder: (context, state) {
          // loading
          if (state is SourceLoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          // error
          else if (state is SourceErrorState) {
            return Column(
              children: [
                Text(
                  state.errorMessage,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),

                ElevatedButton(
                  onPressed: () {
                    viewModel.getSourcesByCategoryId(
                      categoryId: widget.categoryModel.id,
                    );
                    setState(() {});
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
                viewModel.getSourcesByCategoryId(
                  categoryId: widget.categoryModel.id,
                );
                setState(() {});
              },
              backgroundColor: Theme.of(context).primaryColor,
              color: Theme.of(context).scaffoldBackgroundColor,

              child: Column(
                children: [
                  // Source tabs
                  SourcesTabWidget(
                    currentTabIndex: currentTabIndex,
                    sources: state.sourcesList,
                    onTap: (sourcesTabWidgetsCurrentTab) {
                      currentTabIndex = sourcesTabWidgetsCurrentTab;
                      setState(() {});
                    },
                  ),
                  // news
                  NewsWidget(source: state.sourcesList[currentTabIndex]),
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
      

      // FutureBuilder<SourceResponseModel?>(
      //   future: ApiManager.getSourcesByCategory(
      //     categoryId: widget.categoryModel.id,
      //   ),

      //   builder: (context, snapshot) {
      //     // loading
      //     if (snapshot.connectionState == ConnectionState.waiting) {
      //       return Center(child: CircularProgressIndicator());
      //     }
      //     // error
      //     if (snapshot.hasError) {
      //       return Column(
      //         children: [
      //           Text(
      //             AppLocalizations.of(context)!.oops_something_went_wrong,
      //             style: Theme.of(context).textTheme.bodyLarge,
      //           ),

      //           ElevatedButton(
      //             onPressed: () {
      //               ApiManager.getSourcesByCategory(
      //                 categoryId: widget.categoryModel.id,
      //               );
      //               setState(() {});
      //             },
      //             child: Text(AppLocalizations.of(context)!.try_again),
      //           ),
      //         ],
      //       );
      //     }
      //     // error response
      //     if (snapshot.data!.status != 'ok') {
      //       return Column(
      //         children: [
      //           Text(
      //             snapshot.data!.message!,
      //             style: Theme.of(context).textTheme.bodyLarge,
      //           ),
      //           ElevatedButton(
      //             onPressed: () {
      //               ApiManager.getSourcesByCategory(
      //                 categoryId: widget.categoryModel.id,
      //               );
      //               setState(() {});
      //             },
      //             child: Text(AppLocalizations.of(context)!.try_again),
      //           ),
      //         ],
      //       );
      //     }

      //     List<Source> sources = snapshot.data?.sources ?? [];

      //     return RefreshIndicator(
      //       onRefresh: () async {
      //         await ApiManager.getSourcesByCategory(
      //           categoryId: widget.categoryModel.id,
      //         );
      //         setState(() {});
      //       },
      //       backgroundColor: Theme.of(context).primaryColor,
      //       color: Theme.of(context).scaffoldBackgroundColor,

      //       child: Column(
      //         children: [
      //           // Source tabs
      //           SourcesTabWidget(
      //             currentTabIndex: currentTabIndex,
      //             sources: sources,
      //             onTap: (sourcesTabWidgetsCurrentTab) {
      //               currentTabIndex = sourcesTabWidgetsCurrentTab;
      //               setState(() {});
      //             },
      //           ),
      //           // news
      //           NewsWidget(source: sources[currentTabIndex]),
      //         ],
      //       ),
      //     );
      //   },
      // ),
    