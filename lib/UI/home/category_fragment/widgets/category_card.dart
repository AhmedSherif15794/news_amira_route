import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/core/utils/app_colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.image,
    required this.categoryTitle,
    required this.index,
  });
  final String image;
  final String categoryTitle;
  final int index;
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        width: double.infinity,
        height: 240.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          image: DecorationImage(image: AssetImage(image), fit: BoxFit.fill),
        ),
        child: Column(
          crossAxisAlignment:
              index.isEven ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          spacing: 30.h,
          children: [
            SizedBox(),
            // category title
            Text(
              categoryTitle,
              style:
                  //  AppStyles.medium36black,
                  Theme.of(context).textTheme.headlineLarge,
            ),

            SizedBox(),

            //View All
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(36.r),
                color: AppColors.grey,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.min,
                // spacing: 10.w,
                children: [
                  //right arrow
                  if (index.isEven) ...[
                    // view all
                    Padding(
                      padding: EdgeInsets.only(
                        left: 16.w,
                        right: 8.w,
                        top: 14.h,
                        bottom: 14.h,
                      ),
                      child: Text(
                        AppLocalizations.of(context)!.view_all,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                    // Arrow Icon
                    Container(
                      padding: EdgeInsets.all(18.r),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Theme.of(context).scaffoldBackgroundColor,
                      ),
                      child: Icon(
                        Icons.arrow_forward_ios_rounded,
                        color: Theme.of(context).primaryColor,
                        size: 24.r,
                      ),
                    ),
                  ],
                  // left arrow
                  if (index.isOdd) ...[
                    // Arrow Icon
                    Container(
                      padding: EdgeInsets.all(18.r),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Theme.of(context).scaffoldBackgroundColor,
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_rounded,
                        color: Theme.of(context).primaryColor,
                        size: 24.r,
                      ),
                    ),

                    //View All
                    Padding(
                      padding: EdgeInsets.only(
                        right: 16.w,
                        left: 8.w,
                        top: 14.h,
                        bottom: 14.h,
                      ),
                      child: Text(
                        AppLocalizations.of(context)!.view_all,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
