import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/core/utils/app_colors.dart';

class AppFunctions {
  // text field border
  static OutlineInputBorder buildDecorationBorder({Color? borderColor}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16.r),
      borderSide: BorderSide(color: borderColor ?? AppColors.grey, width: 2),
    );
  }

  //  loading dialog
  static void loadingDialog({required BuildContext context}) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder:
          (context) => AlertDialog(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            content: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(
                  color: Theme.of(context).primaryColor,
                ),
              ],
            ),
          ),
    );
  }

  //  pop dialog
  static void popDialog({required BuildContext context}) {
    Navigator.pop(context);
  }

  // message dialog
  static messageDialog({
    required BuildContext context,
    required String message,
    String? title,
  }) async {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            contentPadding: EdgeInsets.all(16.r),
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            content: Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            title:
                title != null
                    ? Text(
                      title,
                      style: Theme.of(context).textTheme.headlineLarge!
                          .copyWith(color: Theme.of(context).primaryColor),
                    )
                    : null,
          ),
    );

    await Future.delayed(Duration(milliseconds: 1500));

    popDialog(context: context);
  }

  static Map<String, int> dateMinusDate({
    required DateTime date1,
    required DateTime date2,
  }) {
    int resultInMinutes = date1.difference(date2).inMinutes;
    // minutes
    if (resultInMinutes < 60) {
      return {"minutes": resultInMinutes};
    }
    // hours
    else if (resultInMinutes < 1440) {
      int resultInHours = date1.difference(date2).inHours;
      return {"hours ": resultInHours};
    }
    // days
    else {
      int resultInDays = date1.difference(date2).inDays;
      return {"days ": resultInDays};
    }
  }
}
