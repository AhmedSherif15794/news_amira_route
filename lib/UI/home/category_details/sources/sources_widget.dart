import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/Api/api_manager.dart';
import 'package:news_amira_route/UI/home/category_details/news/news_widget.dart';
import 'package:news_amira_route/UI/home/category_details/sources/sources_tab_widget.dart';
import 'package:news_amira_route/models/category_model.dart';
import 'package:news_amira_route/models/source_response_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SourcesWidget extends StatefulWidget {
  const SourcesWidget({super.key, required this.categoryModel});
  final CategoryModel categoryModel;
  @override
  State<SourcesWidget> createState() => _SourcesWidgetState();
}

class _SourcesWidgetState extends State<SourcesWidget> {
  int currentTabIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),

      child: FutureBuilder<SourceResponseModel?>(
        future: ApiManager.getSourcesByCategory(
          categoryId: widget.categoryModel.id,
        ),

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
                  AppLocalizations.of(context)!.oops_something_went_wrong,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),

                ElevatedButton(
                  onPressed: () {
                    ApiManager.getSourcesByCategory(
                      categoryId: widget.categoryModel.id,
                    );
                    setState(() {});
                  },
                  child: Text(AppLocalizations.of(context)!.try_again),
                ),
              ],
            );
          }
          // error response
          if (snapshot.data!.status != 'ok') {
            return Column(
              children: [
                Text(
                  snapshot.data!.message!,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                ElevatedButton(
                  onPressed: () {
                    ApiManager.getSourcesByCategory(
                      categoryId: widget.categoryModel.id,
                    );
                    setState(() {});
                  },
                  child: Text(AppLocalizations.of(context)!.try_again),
                ),
              ],
            );
          }

          List<Source> sources = snapshot.data?.sources ?? [];

          return RefreshIndicator(
            onRefresh: () async {
              await ApiManager.getSourcesByCategory(
                categoryId: widget.categoryModel.id,
              );
              setState(() {});
            },
            backgroundColor: Theme.of(context).primaryColor,
            color: Theme.of(context).scaffoldBackgroundColor,

            child: Column(
              children: [
                // Source tabs
                SourcesTabWidget(
                  currentTabIndex: currentTabIndex,
                  sources: sources,
                  onTap: (sourcesTabWidgetsCurrentTab) {
                    currentTabIndex = sourcesTabWidgetsCurrentTab;
                    setState(() {});
                  },
                ),
                // news
                NewsWidget(source: sources[currentTabIndex]),
              ],
            ),
          );
        },
      ),
    );
  }
}
