// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/Api/api_manager.dart';
import 'package:news_amira_route/models/source_response_model.dart';

class CategoryDetails extends StatefulWidget {
  CategoryDetails({super.key});
  int currentTabIndex = 0;
  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: FutureBuilder<SourceResponseModel?>(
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
                  snapshot.error.toString(),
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
          return ListView.separated(
            scrollDirection: Axis.horizontal,
            separatorBuilder: (context, index) => SizedBox(width: 10.w),
            itemCount: snapshot.data?.sources?.length ?? 0,
            itemBuilder:
                (context, index) => InkWell(
                  onTap: () {
                    widget.currentTabIndex = index;
                    setState(() {});
                  },
                  child: Text(
                    snapshot.data?.sources?[index].name ?? "",
                    style:
                        widget.currentTabIndex == index
                            ? Theme.of(
                              context,
                            ).textTheme.displayMedium!.copyWith(
                              decoration: TextDecoration.underline,
                              decorationColor: Theme.of(context).primaryColor,
                              decorationThickness: 2,
                            )
                            : Theme.of(context).textTheme.bodySmall,
                  ),
                ),
          );
        },
      ),
    );
  }
}
