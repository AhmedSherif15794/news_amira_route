import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/UI/home/category_details/widgets/news_widget.dart';
import 'package:news_amira_route/models/source_response_model.dart';
import 'package:news_amira_route/providers/source_tab_index_provider.dart';
import 'package:news_amira_route/utils/app_colors.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class SourcesTabWidget extends StatefulWidget {
  SourcesTabWidget({
    super.key,
    required this.sources,
    // required this.currentTabIndex,
    // required this.onTap,
  });
  List<Source> sources;
  // int currentTabIndex;
  // final void Function() onTap;

  @override
  State<SourcesTabWidget> createState() => _SourcesTabWidgetState();
}

class _SourcesTabWidgetState extends State<SourcesTabWidget> {
  @override
  Widget build(BuildContext context) {
    var tabProvider = Provider.of<SourceTabIndexProvider>(context);

    return DefaultTabController(
      length: widget.sources.length,
      initialIndex: tabProvider.currentTabIndex,
      child: Column(
        children: [
          TabBar(
            onTap: (value) {
              tabProvider.changeTabIndex(value);
            },

            isScrollable: true,
            tabAlignment: TabAlignment.start,
            dividerColor: AppColors.transparent,
            indicatorColor: AppColors.transparent,
            padding: EdgeInsets.symmetric(vertical: 12.h),
            tabs:
                widget.sources
                    .map(
                      (e) => Text(
                        e.name ?? '',
                        style:
                            tabProvider.currentTabIndex ==
                                    widget.sources.indexOf(e)
                                ? Theme.of(
                                  context,
                                ).textTheme.displayMedium!.copyWith(
                                  decoration: TextDecoration.underline,
                                  decorationColor:
                                      Theme.of(context).primaryColor,
                                  decorationThickness: 2,
                                )
                                : Theme.of(context).textTheme.bodySmall,
                      ),
                    )
                    .toList(),
          ),

          // Expanded(
          //   child: TabBarView(
          //     physics: AlwaysScrollableScrollPhysics(),

          //     children:
          //         widget.sources.map((e) {
          //           return NewsWidget(source: e);
          //         }).toList(),
          //   ),
          // ),
        ],
      ),
    );
    // return ListView.separated(
    //   scrollDirection: Axis.horizontal,

    //   separatorBuilder: (context, index) => SizedBox(width: 10.w),

    //   itemCount: widget.sources.length,

    //   itemBuilder:
    //       (context, index) => GestureDetector(
    //         onTap: () {
    //           tabProvider.changeTabIndex(index);
    //           setState(() {});
    //           // widget.onTap();
    //           log("widget.currentTabIndex  :  ${tabProvider.currentTabIndex}");
    //         },

    //         child: Text(
    //           widget.sources[index].name ?? "",
    //           style:
    //               tabProvider.currentTabIndex == index
    //                   ? Theme.of(context).textTheme.displayMedium!.copyWith(
    //                     decoration: TextDecoration.underline,
    //                     decorationColor: Theme.of(context).primaryColor,
    //                     decorationThickness: 2,
    //                   )
    //                   : Theme.of(context).textTheme.bodySmall,
    //         ),
    //       ),
    // );
  }
}
