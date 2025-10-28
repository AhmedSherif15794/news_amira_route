import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:news_amira_route/Api/api_manager.dart';
import 'package:news_amira_route/UI/home/category_details/news/widgets/news_bottom_sheet.dart';
import 'package:news_amira_route/UI/home/category_details/news/widgets/news_item.dart';
import 'package:news_amira_route/models/news_response_model.dart';
import 'package:news_amira_route/utils/app_assets.dart';
import 'package:news_amira_route/utils/app_colors.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  TextEditingController searchController = TextEditingController();
  ScrollController scrollController = ScrollController();
  List<Article> articles = [];
  int page = 1;
  Future<NewsResponseModel?>? future;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      scrollController.addListener(() {
        if (scrollController.position.pixels ==
                scrollController.position.maxScrollExtent &&
            !isLoading &&
            future != null) {
          loadMore();
        }
      });
    });
  }

  void loadMore() {
    setState(() {
      page++;
      isLoading = true;
    });
    ApiManager.getNewsByquery(page: page, query: searchController.text).then((
      value,
    ) {
      if (value != null &&
          value.articles != null &&
          value.articles!.isNotEmpty) {
        setState(() {
          articles.addAll(value.articles ?? []);
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
      }
    });
    setState(() {});
  }

  @override
  void dispose() {
    scrollController.dispose();
    searchController.dispose();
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
                controller: searchController,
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

                onSubmitted: (value) async {
                  if (value.isEmpty) {
                    future = null;
                    articles.clear();
                    setState(() {});
                    return;
                  }

                  articles.clear();
                  future = ApiManager.getNewsByquery(page: page, query: value);
                  setState(() {});
                },
              ),

              if (future == null) ...[
                SizedBox(height: 300.h),
                Text(
                  "Search for any news ",
                  style: Theme.of(context).textTheme.displayLarge,
                  textAlign: TextAlign.center,
                ),
              ],

              // future builder
              if (future != null) ...[
                FutureBuilder<NewsResponseModel?>(
                  future: future,
                  builder: (context, snapshot) {
                    // news loading
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: CircularProgressIndicator());
                    }
                    // news error response
                    if (snapshot.hasError) {
                      return Column(
                        children: [
                          Text(
                            AppLocalizations.of(
                              context,
                            )!.oops_something_went_wrong,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),

                          ElevatedButton(
                            onPressed: () {
                              future = ApiManager.getNewsByquery(
                                page: page,
                                query: searchController.text,
                              );
                              setState(() {});
                            },
                            child: Text(
                              AppLocalizations.of(context)!.try_again,
                            ),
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
                              future = ApiManager.getNewsByquery(
                                page: page,
                                query: searchController.text,
                              );
                              setState(() {});
                            },
                            child: Text(
                              AppLocalizations.of(context)!.try_again,
                            ),
                          ),
                        ],
                      );
                    }

                    List<Article> newsList = snapshot.data?.articles ?? [];

                    if (newsList.isEmpty) {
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

                    if (articles.isEmpty) {
                      articles.addAll(newsList);
                    }

                    // The data
                    return Expanded(
                      child: ListView.separated(
                        controller: scrollController,
                        itemCount: articles.length + 1,

                        separatorBuilder:
                            (context, index) => SizedBox(height: 16.h),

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
                                      description:
                                          articles[index].description ?? "",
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
                                publishedTime:
                                    articles[index].publishedAt ?? '',
                              ),
                            );
                          }
                          return Center(child: CircularProgressIndicator());
                        },
                      ),
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
