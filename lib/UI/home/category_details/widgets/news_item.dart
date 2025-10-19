// ignore_for_file: must_be_immutable

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_amira_route/providers/app_language_provider.dart';
import 'package:news_amira_route/utils/app_assets.dart';
import 'package:news_amira_route/utils/app_functions.dart';
import 'package:news_amira_route/utils/app_styles.dart';
import 'package:provider/provider.dart';

class NewsItem extends StatelessWidget {
  NewsItem({
    super.key,
    required this.image,
    required this.title,
    required this.author,
    required this.publishedTime,
    required this.sourceID,
  });
  final String image;
  final String title;
  final String author;
  final String publishedTime;
  final String sourceID;
  DateTime? formatedDate;

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    // "2025-09-17T19:55:35Z"
    formatedDate = DateTime.parse(publishedTime);
    Map<String, int> mapTimeAgo = AppFunctions.dateMinusDate(
      date1: DateTime.now(),
      date2: formatedDate!,
    );
    return Container(
      padding: EdgeInsets.all(8.r),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).primaryColor, width: 2),
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        spacing: 12.h,
        children: [
          // image
          ClipRRect(
            borderRadius: BorderRadius.circular(16.r),
            child: CachedNetworkImage(
              imageUrl: image,

              placeholder:
                  (context, url) =>
                      const Center(child: CircularProgressIndicator()),
              errorWidget:
                  (context, url, error) => Image.asset(
                    AppAssets.newsDefaultImage,
                    height: 300.h,
                    fit: BoxFit.cover,
                  ),
              height: 300.h,
              fit: BoxFit.cover,
            ),
          ),

          // title
          Text(title, style: Theme.of(context).textTheme.displayMedium),

          // Author & publishedTime
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 15.w,
            children: [
              // Author
              Expanded(
                child: Text(
                  "${AppLocalizations.of(context)!.by} : $author",
                  style: AppStyles.medium12grey,
                ),
              ),

              // published at
              // if(languageProvider.isArabic())...[

              //    Text(
              //   mapTimeAgo.keys.first == "minutes"
              //       ? "${AppLocalizations.of(context)!.minutes_ago} ${mapTimeAgo.values.first}"
              //       : mapTimeAgo.keys.first == "hours"
              //       ? "${AppLocalizations.of(context)!.hours_ago} ${mapTimeAgo.values.first}"
              //       : "${AppLocalizations.of(context)!.days_ago} ${mapTimeAgo.values.first}",

              //   style: AppStyles.medium12grey,
              // ),
              // ],
              // else ...[]
              languageProvider.isArabic()
                  ? Text(
                    mapTimeAgo.keys.first == "minutes"
                        ? "${AppLocalizations.of(context)!.minutes_ago} ${mapTimeAgo.values.first}"
                        : mapTimeAgo.keys.first == "hours"
                        ? "${AppLocalizations.of(context)!.hours_ago} ${mapTimeAgo.values.first}"
                        : "${AppLocalizations.of(context)!.days_ago} ${mapTimeAgo.values.first}",

                    style: AppStyles.medium12grey,
                  )
                  : Text(
                    mapTimeAgo.keys.first == "minutes"
                        ? "${mapTimeAgo.values.first} ${AppLocalizations.of(context)!.minutes_ago}"
                        : mapTimeAgo.keys.first == "hours"
                        ? "${mapTimeAgo.values.first}  ${AppLocalizations.of(context)!.hours_ago}"
                        : "${mapTimeAgo.values.first}  ${AppLocalizations.of(context)!.days_ago}",

                    style: AppStyles.medium12grey,
                  ),
            ],
          ),
        ],
      ),
    );
  }
}
