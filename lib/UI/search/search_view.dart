import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:news_amira_route/UI/home/category_details/news/widgets/news_bottom_sheet.dart';
import 'package:news_amira_route/UI/home/category_details/news/widgets/news_item.dart';
import 'package:news_amira_route/UI/search/cubit/search_cubit.dart';
import 'package:news_amira_route/UI/search/cubit/search_states.dart';
import 'package:news_amira_route/core/di/di.dart';
import 'package:news_amira_route/core/utils/app_assets.dart';
import 'package:news_amira_route/core/utils/app_colors.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  SearchCubit viewModel = SearchCubit(newsRepository: injectNewsRepository());

  @override
  void initState() {
    super.initState();
    viewModel.scrollController.addListener(() {
      if (viewModel.scrollController.position.atEdge &&
          viewModel.scrollController.position.pixels != 0 &&
          !viewModel.isLoading) {
        log("Pagenation On");
        viewModel.getNewsByQuery(
          query: viewModel.searchController.text,
          loadMore: true,
        );
      }
    });
  }

  @override
  void dispose() {
    viewModel.scrollController.dispose();
    viewModel.searchController.dispose();
    viewModel.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: Column(
            spacing: 10.h,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // search
              TextField(
                controller: viewModel.searchController,
                style: Theme.of(context).textTheme.bodyLarge,
                cursorColor: Theme.of(context).primaryColor,
                keyboardType: TextInputType.webSearch,

                decoration: InputDecoration(
                  hintText: AppLocalizations.of(context)!.search,

                  prefixIcon:
                  // search Icon
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 12.h,
                    ),
                    child: SvgPicture.asset(
                      AppAssets.searchIcon,
                      colorFilter: ColorFilter.mode(
                        Theme.of(context).primaryColor,
                        BlendMode.srcIn,
                      ),
                      width: 30.w,
                      height: 30.h,
                    ),
                  ),

                  suffixIcon:
                  // close Icon
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 12.h,
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: SvgPicture.asset(
                        AppAssets.closeIcon,
                        colorFilter: ColorFilter.mode(
                          Theme.of(context).primaryColor,
                          BlendMode.srcIn,
                        ),
                        width: 30.w,
                        height: 30.h,
                      ),
                    ),
                  ),
                ),

                onSubmitted: (value) {
                  // search
                  viewModel.getNewsByQuery(query: value);
                },
              ),

              BlocBuilder<SearchCubit, SearchStates>(
                bloc: viewModel,
                builder: (context, state) {
                  if (state is SearchInitialState) {
                    // didn't search yet
                    return Column(
                      children: [
                        SizedBox(height: 300.h),
                        Text(
                          state.initialMessage,
                          style: Theme.of(context).textTheme.displayLarge,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    );
                  }
                  // success
                  else if (state is SearchSuccessState) {
                    // no data
                    if (state.newsList.isEmpty) {
                      return Column(
                        children: [
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.4,
                          ),
                          Text(
                            AppLocalizations.of(context)!.no_news_right_now,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ],
                      );
                    }
                    // the data
                    return Expanded(
                      child: ListView.separated(
                        controller: viewModel.scrollController,
                        itemCount: state.newsList.length + 1,

                        separatorBuilder:
                            (context, index) => SizedBox(height: 16.h),

                        itemBuilder: (context, index) {
                          if (index < state.newsList.length) {
                            return GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                  backgroundColor: AppColors.transparent,
                                  isScrollControlled: true,
                                  context: context,
                                  builder: (context) {
                                    return NewsBottomSheet(
                                      description:
                                          state.newsList[index].description ??
                                          "",
                                      image: state.newsList[index].urlToImage!,
                                      url: state.newsList[index].url ?? "",
                                    );
                                  },
                                );
                              },
                              child: NewsItem(
                                image: state.newsList[index].urlToImage ?? "",
                                title: state.newsList[index].title ?? "",
                                author: state.newsList[index].author ?? "",
                                publishedTime:
                                    state.newsList[index].publishedAt ?? '',
                              ),
                            );
                          } else {
                            // return Center(child: CircularProgressIndicator());
                            return BlocSelector<
                              SearchCubit,
                              SearchStates,
                              bool
                            >(
                              bloc: viewModel,
                              selector: (state) {
                                return viewModel.isLoading;
                              },
                              builder: (context, isLoading) {
                                log("The state is ::$isLoading");
                                if (viewModel.isLoading) {
                                  return Center(
                                    child: CircularProgressIndicator(),
                                  );
                                } else {
                                  return SizedBox();
                                }
                              },
                            );
                          }
                        },
                      ),
                    );
                  }
                  // error
                  else if (state is SearchErrorState) {
                    // error
                    return Column(
                      children: [
                        Text(
                          state.errorMessage,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),

                        ElevatedButton(
                          onPressed: () {
                            viewModel.getNewsByQuery(
                              query: viewModel.searchController.text,
                            );
                          },
                          child: Text(AppLocalizations.of(context)!.try_again),
                        ),
                      ],
                    );
                  }
                  // loading
                  else {
                    // loading
                    return Center(child: CircularProgressIndicator());
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
