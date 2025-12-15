import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/core/utils/app_assets.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_amira_route/core/utils/app_functions.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsBottomSheet extends StatelessWidget {
  const NewsBottomSheet({
    super.key,
    required this.description,
    required this.image,
    required this.url,
  });
  final String image;
  final String description;
  final String url;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.circular(22.r),
      ),
      margin: EdgeInsets.all(16.r),
      padding: EdgeInsets.all(16.r),
      child: Column(
        spacing: 12.h,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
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

          // description
          Text(
            description,
            style: Theme.of(context).textTheme.displayMedium!.copyWith(
              color: Theme.of(context).scaffoldBackgroundColor,
            ),
          ),

          ElevatedButton(
            onPressed: () async {
              try {
                await launchUrl(Uri.parse(url));
              } catch (e) {
                AppFunctions.messageDialog(
                  context: context,
                  message: e.toString(),
                );
              }
            },
            child: Text(AppLocalizations.of(context)!.view_full_articel),
          ),
        ],
      ),
    );
  }
}
