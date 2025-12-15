import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/core/utils/app_colors.dart';
import 'package:news_amira_route/data/models/source_response_model.dart';

// ignore: must_be_immutable
class SourcesTabWidget extends StatefulWidget {
  SourcesTabWidget({
    super.key,
    required this.sources,
    required this.currentTabIndex,
    required this.onTap,
  });
  List<Source> sources;
  // int currentTabIndex;
  final void Function(int) onTap;
  final int currentTabIndex;

  @override
  State<SourcesTabWidget> createState() => _SourcesTabWidgetState();
}

class _SourcesTabWidgetState extends State<SourcesTabWidget> {
  @override
  Widget build(BuildContext context) {
    log("currentTabIndex build : ${widget.currentTabIndex}");
    return DefaultTabController(
      length: widget.sources.length,
      initialIndex: widget.currentTabIndex,
      //  tabProvider.currentTabIndex,
      child: Column(
        children: [
          TabBar(
            onTap: (value) {
              widget.onTap(value);
            },

            isScrollable: true,
            tabAlignment: TabAlignment.start,
            dividerColor: AppColors.transparent,
            indicatorColor: AppColors.transparent,
            padding: EdgeInsets.symmetric(vertical: 12.h),
            tabs:
                widget.sources.map((e) {
                  return Text(
                    e.name ?? '',
                    style:
                        widget.currentTabIndex == widget.sources.indexOf(e)
                            ? Theme.of(
                              context,
                            ).textTheme.displayMedium!.copyWith(
                              decoration: TextDecoration.underline,
                              decorationColor: Theme.of(context).primaryColor,
                              decorationThickness: 2,
                            )
                            : Theme.of(context).textTheme.bodySmall,
                  );
                }).toList(),
          ),
        ],
      ),
    );
  }
}
