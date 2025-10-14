import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/models/source_response_model.dart';

// ignore: must_be_immutable
class SourcesTabWidget extends StatefulWidget {
  SourcesTabWidget({
    super.key,
    required this.sources,
    // required this.currentTabIndex,
    // required this.onTap,
  });
  List<Source> sources;
  int currentTabIndex = 0;
  // void Function() onTap;
  @override
  State<SourcesTabWidget> createState() => _SourcesTabWidgetState();
}

class _SourcesTabWidgetState extends State<SourcesTabWidget> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,

      separatorBuilder: (context, index) => SizedBox(width: 10.w),

      itemCount: widget.sources.length,

      itemBuilder:
          (context, index) => GestureDetector(
            onTap: () {
              widget.currentTabIndex = index;
              // widget.onTap();
              setState(() {});
              log("widget.currentTabIndex  :  ${widget.currentTabIndex}");
            },
            child: Text(
              widget.sources[index].name ?? "",
              style:
                  widget.currentTabIndex == index
                      ? Theme.of(context).textTheme.displayMedium!.copyWith(
                        decoration: TextDecoration.underline,
                        decorationColor: Theme.of(context).primaryColor,
                        decorationThickness: 2,
                      )
                      : Theme.of(context).textTheme.bodySmall,
            ),
          ),
    );
  }
}
