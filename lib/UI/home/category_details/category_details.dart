import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/Api/api_manager.dart';
import 'package:news_amira_route/UI/home/category_details/widgets/news_widget.dart';
import 'package:news_amira_route/UI/home/category_details/widgets/sources_tab_widget.dart';
import 'package:news_amira_route/models/source_response_model.dart';
import 'package:news_amira_route/providers/source_tab_index_provider.dart';
import 'package:provider/provider.dart';

class CategoryDetails extends StatefulWidget {
  const CategoryDetails({super.key});
  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    var tabProvider = Provider.of<SourceTabIndexProvider>(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        children: [
          // sources Tabs
          FutureBuilder<SourceResponseModel?>(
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

              List<Source> sources = snapshot.data?.sources ?? [];
              log(tabProvider.currentTabIndex.toString());
              return Expanded(
                child: Column(
                  children: [
                    // Source tabs
                    Container(
                      height: 30.h,
                      child: SourcesTabWidget(
                        sources: sources,
                        // currentTabIndex: tabProvider.currentTabIndex,
                        // onTap: () {
                        //   setState(() {
                        //     tabProvider.changeTabIndex(currentTabIndex);
                        //   });
                        // },
                      ),
                    ),
                    // news
                    NewsWidget(source: sources[tabProvider.currentTabIndex]),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
