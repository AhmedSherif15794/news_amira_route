// ignore_for_file: must_be_immutable

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_amira_route/utils/app_assets.dart';
import 'package:news_amira_route/utils/app_styles.dart';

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
    // "2025-09-17T19:55:35Z"
    // formatedDate = DateTime.parse(
    //   "${publishedTime.substring(0, 10)} ${publishedTime.substring(11, 19)}",
    // );
    // log(publishedTime);
    // log(formatedDate.toString());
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
            // Image.network(
            //   image,
            //   // width: double.infinity,
            //   height: 300.h,
            //   fit: BoxFit.cover,
            // ),
          ),

          // title
          Text(title, style: Theme.of(context).textTheme.displayMedium),

          // Author & publishedTime
          Column(
            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Author
              Text(
                "${AppLocalizations.of(context)!.by} : $author",
                style: AppStyles.medium12grey,
              ),
              // published at
              Text(
                // "${AppFunctions.dateMinusDate(date1: formatedDate!, date2: DateTime.now())}  ${AppLocalizations.of(context)!.minutes_ago}",
                publishedTime,
                style: AppStyles.medium12grey,
              ),
              // source Id
              Text(
                // "${AppFunctions.dateMinusDate(date1: formatedDate!, date2: DateTime.now())}  ${AppLocalizations.of(context)!.minutes_ago}",
                sourceID,
                style: AppStyles.medium12grey,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
