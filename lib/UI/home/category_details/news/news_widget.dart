import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/Api/api_manager.dart';
import 'package:news_amira_route/UI/home/category_details/news/widgets/news_bottom_sheet.dart';
import 'package:news_amira_route/UI/home/category_details/news/widgets/news_item.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_amira_route/models/news_response_model.dart';
import 'package:news_amira_route/models/source_response_model.dart';
import 'package:news_amira_route/utils/app_colors.dart';

// ignore: must_be_immutable
class NewsWidget extends StatefulWidget {
  NewsWidget({super.key, required this.source});
  Source source;
  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  int page = 1;
  bool isLoading = false;
  ScrollController scrollController = ScrollController();
  List<Article> articles = [];
  late Future<NewsResponseModel?> firstApiFuture;

  @override
  void initState() {
    firstApiFuture = ApiManager.getNewsBySource(
      sourceId: widget.source.id ?? '',
      page: page,
    );

    scrollController.addListener(() {
      if (scrollController.position.atEdge &&
          scrollController.position.pixels != 0 &&
          !isLoading) {
        loadMore();
      }
    });
    super.initState();
  }

  void loadMore() {
    isLoading = true;
    setState(() {
      page++;
      ApiManager.getNewsBySource(
        sourceId: widget.source.id ?? '',
        page: page,
      ).then((value) {
        if (value != null &&
            value.articles != null &&
            value.articles!.isNotEmpty) {
          setState(() {
            articles.addAll(value.articles ?? []);
            isLoading = false;
          });
        } else {
          isLoading = false;
        }
      });
    });
  }

  @override
  void didUpdateWidget(covariant NewsWidget oldWidget) {
    if (oldWidget.source.id != widget.source.id) {
      articles = [];
      page = 1;
      firstApiFuture = ApiManager.getNewsBySource(
        sourceId: widget.source.id ?? '',
        page: page,
      );
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<NewsResponseModel?>(
      future: firstApiFuture,
      //  ApiManager.getNews(
      //   sourceId: widget.source.sourceId ?? '',
      //   pageSize: 10,
      //   page: 100,
      // ),
      builder: (context, snapshot) {
        // news loading
        if (snapshot.connectionState == ConnectionState.waiting &&
            articles.isEmpty) {
          return Center(child: CircularProgressIndicator());
        }
        // news error response
        if (snapshot.hasError) {
          return Column(
            children: [
              Text(
                AppLocalizations.of(context)!.oops_something_went_wrong,
                style: Theme.of(context).textTheme.bodyLarge,
              ),

              ElevatedButton(
                onPressed: () {
                  firstApiFuture = ApiManager.getNewsBySource(
                    sourceId: widget.source.id ?? '',
                    page: page,
                  );
                  setState(() {});
                },
                child: Text(AppLocalizations.of(context)!.try_again),
              ),
            ],
          );
        }
        // error response
        if (snapshot.data?.status != 'ok') {
          return Column(
            children: [
              Text(
                snapshot.data!.message!,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              ElevatedButton(
                onPressed: () {
                  ApiManager.getNewsBySource(
                    sourceId: widget.source.id ?? '',
                    page: page,
                  );
                  setState(() {});
                },
                child: Text(AppLocalizations.of(context)!.try_again),
              ),
            ],
          );
        }

        List<Article> newsList = snapshot.data?.articles ?? [];

        if (newsList.isEmpty) {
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
        if (articles.isEmpty) {
          articles.addAll(newsList);
        }

        // The data
        return Expanded(
          child: ListView.separated(
            controller: scrollController,

            itemCount: articles.length + 1,

            separatorBuilder: (context, index) => SizedBox(height: 16.h),

            itemBuilder: (context, index) {
              if (index < articles.length) {
                return GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      backgroundColor: AppColors.transparent,
                      isScrollControlled: true,
                      context: context,
                      builder: (context) {
                        return NewsBottomSheet(
                          description: articles[index].description ?? "",
                          image: articles[index].urlToImage!,
                          url: articles[index].url ?? "",
                        );
                      },
                    );
                  },
                  child: NewsItem(
                    image: articles[index].urlToImage ?? "",
                    title: articles[index].title ?? "",
                    author: articles[index].author ?? "",
                    publishedTime: articles[index].publishedAt ?? '',
                  ),
                );
              }
              return Center(child: CircularProgressIndicator());
            },
          ),
        );
      },
    );
  }
}
