import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/Api/api_manager.dart';
import 'package:news_amira_route/UI/home/category_details/widgets/news_item.dart';
import 'package:news_amira_route/UI/home/category_details/widgets/sources_tab_widget.dart';
import 'package:news_amira_route/models/news_response_model.dart';
import 'package:news_amira_route/models/source_response_model.dart';

class CategoryDetails extends StatefulWidget {
  const CategoryDetails({super.key});
  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  int currentTabIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: FutureBuilder<SourceResponseModel?>(
        future: ApiManager.getSources(),
        builder: (context, snapshot) {
          // loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          // error
          if (snapshot.hasError) {
            return Column(
              children: [
                Text(
                  "Oops, Something went wrong!!",
                  style: Theme.of(context).textTheme.bodyLarge,
                ),

                ElevatedButton(
                  onPressed: () {
                    ApiManager.getSources();
                    setState(() {});
                  },
                  child: Text("try again"),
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
                    ApiManager.getSources();
                    setState(() {});
                  },
                  child: Text("try again"),
                ),
              ],
            );
          }
          return Column(
            children: [
              // Source tabs
              Container(
                height: 30.h,
                // color: AppColors.red,
                child: SourcesTabWidget(
                  sources: snapshot.data?.sources ?? [],
                  // currentTabIndex: currentTabIndex,
                  // onTap: () {
                  //   ApiManager.getNews(
                  //     snapshot.data!.sources![currentTabIndex].id!,
                  //   );
                  //   setState(() {});
                  //   log(snapshot.data!.sources![currentTabIndex].id!);
                  //   log("real current index is :  $currentTabIndex");
                  // },
                ),
              ),

              // News
              FutureBuilder<NewsResponseModel?>(
                future: ApiManager.getNews(
                  snapshot.data!.sources![currentTabIndex].id!,
                ),
                builder: (context, news) {
                  // news loading
                  if (news.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }
                  // news error response
                  if (news.hasError) {
                    return Column(
                      children: [
                        Text(
                          "Oops, Something went wrong!!",
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),

                        ElevatedButton(
                          onPressed: () {
                            ApiManager.getNews(
                              snapshot.data!.sources![currentTabIndex].id!,
                            );
                            setState(() {});
                          },
                          child: Text("try again"),
                        ),
                      ],
                    );
                  }
                  // error response
                  if (news.data?.status != 'ok') {
                    return Column(
                      children: [
                        Text(
                          news.data!.message!,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        ElevatedButton(
                          onPressed: () {
                            ApiManager.getNews(
                              snapshot.data!.sources![currentTabIndex].id!,
                            );
                            setState(() {});
                          },
                          child: Text("try again"),
                        ),
                      ],
                    );
                  }
                  return Expanded(
                    child: ListView.separated(
                      itemCount: news.data?.articles?.length ?? 0,

                      separatorBuilder:
                          (context, index) => SizedBox(height: 12.h),

                      itemBuilder: (context, index) {
                        return NewsItem(
                          image: news.data!.articles![index].urlToImage!,
                          title: news.data!.articles![index].title!,
                          author: news.data!.articles![index].author!,
                          publishedTime:
                              news.data!.articles![index].publishedAt!,
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
