// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_amira_route/utils/app_styles.dart';

class NewsItem extends StatelessWidget {
  NewsItem({
    super.key,
    required this.image,
    required this.title,
    required this.author,
    required this.publishedTime,
  });
  final String image;
  final String title;
  final String author;
  final String publishedTime;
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
            child: Image.network(image),
          ),

          // title
          Text(title, style: Theme.of(context).textTheme.displayMedium),

          // Author & publishedTime
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
            ],
          ),
        ],
      ),
    );
  }
}
