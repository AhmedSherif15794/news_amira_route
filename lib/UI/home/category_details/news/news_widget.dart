import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/UI/home/category_details/news/widgets/news_bottom_sheet.dart';
import 'package:news_amira_route/UI/home/category_details/news/widgets/news_item.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_amira_route/UI/home/cubit/home_states.dart';
import 'package:news_amira_route/UI/home/cubit/home_view_model.dart';
import 'package:news_amira_route/data/models/source_response_model.dart';
import 'package:news_amira_route/core/utils/app_colors.dart';

// ignore: must_be_immutable
class NewsWidget extends StatefulWidget {
  NewsWidget({super.key, required this.source});
  Source source;
  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  late HomeViewModel homeViewModel;
  @override
  void initState() {
    homeViewModel = BlocProvider.of<HomeViewModel>(context);
    homeViewModel.getNewsBySource(sourceId: widget.source.id!);

    homeViewModel.scrollController.addListener(() async {
      final List<ConnectivityResult> connectivityResult =
          await (Connectivity().checkConnectivity());
      // no internet => local
      if (homeViewModel.scrollController.position.atEdge &&
          homeViewModel.scrollController.position.pixels != 0 &&
          !homeViewModel.isLoading &&
          !connectivityResult.contains(ConnectivityResult.none)) {
        homeViewModel.getNewsBySource(
          sourceId: widget.source.id!,
          loadMore: true,
        );
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeViewModel, HomeStates>(
      buildWhen: (previous, current) {
        if (current is NewsStates) {
          return true;
        }
        return false;
      },
      builder: (context, state) {
        // error
        if (state is NewsErrorState) {
          return Column(
            spacing: 22.h,
            children: [
              Center(
                child: Text(
                  state.errorMessage == "Oops, something went wrong"
                      ? AppLocalizations.of(context)!.oops_something_went_wrong
                      : state.errorMessage,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  homeViewModel.getNewsBySource(sourceId: widget.source.id!);
                },
                child: Text(AppLocalizations.of(context)!.try_again),
              ),
            ],
          );
        }
        // success
        else if (state is NewsSuccessState) {
          if (state.newslist.isEmpty) {
            return Column(
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.4),
                Text(
                  AppLocalizations.of(context)!.no_news_right_now,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            );
          }
          return ListView.separated(
            controller: homeViewModel.scrollController,

            itemCount: state.newslist.length + 1,

            separatorBuilder: (context, index) => SizedBox(height: 16.h),

            itemBuilder: (context, index) {
              if (index < state.newslist.length) {
                return GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      backgroundColor: AppColors.transparent,
                      isScrollControlled: true,
                      context: context,
                      builder: (context) {
                        return NewsBottomSheet(
                          description: state.newslist[index].description ?? "",
                          image: state.newslist[index].urlToImage!,
                          url: state.newslist[index].url ?? "",
                        );
                      },
                    );
                  },
                  child: NewsItem(
                    image: state.newslist[index].urlToImage ?? "",
                    title: state.newslist[index].title ?? "",
                    author: state.newslist[index].author ?? "",
                    publishedTime: state.newslist[index].publishedAt ?? '',
                  ),
                );
              }
              return Center(child: CircularProgressIndicator());
            },
          );
        }
        // loading
        else {
          return Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
