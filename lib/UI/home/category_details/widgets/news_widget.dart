import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/Api/api_manager.dart';
import 'package:news_amira_route/UI/home/category_details/widgets/news_bottom_sheet.dart';
import 'package:news_amira_route/UI/home/category_details/widgets/news_item.dart';
import 'package:news_amira_route/models/news_response_model.dart';
import 'package:news_amira_route/models/source_response_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_amira_route/utils/app_colors.dart';

// ignore: must_be_immutable
class NewsWidget extends StatefulWidget {
  NewsWidget({super.key, required this.source});
  Source source;
  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<NewsResponseModel?>(
      future: ApiManager.getNews(widget.source.id ?? ''),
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
                AppLocalizations.of(context)!.oops_something_went_wrong,
                style: Theme.of(context).textTheme.bodyLarge,
              ),

              ElevatedButton(
                onPressed: () {
                  ApiManager.getNews(widget.source.id ?? '');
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
                  ApiManager.getNews(widget.source.id ?? '');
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
        return Expanded(
          child: ListView.separated(
            itemCount: newsList.length,

            separatorBuilder: (context, index) => SizedBox(height: 16.h),

            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  showModalBottomSheet(
                    backgroundColor: AppColors.transparent,
                    isScrollControlled: true,
                    context: context,
                    builder: (context) {
                      return NewsBottomSheet(
                        description: newsList[index].description ?? "AnyThing",
                        image: newsList[index].urlToImage!,
                        url: newsList[index].url ?? "",
                      );
                    },
                  );
                },
                child: NewsItem(
                  image: newsList[index].urlToImage ?? "",
                  title: newsList[index].title ?? "",
                  author: newsList[index].author ?? "",
                  publishedTime: newsList[index].publishedAt ?? '',
                  sourceID: newsList[index].source!.id!,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
