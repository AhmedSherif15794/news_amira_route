import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/core/utils/app_colors.dart';
import 'package:news_amira_route/core/utils/app_functions.dart';
import 'package:news_amira_route/core/utils/app_styles.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.white,
    primaryColor: AppColors.black,

    // appbar theme
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.transparent,
      centerTitle: true,
      surfaceTintColor: AppColors.transparent,
      titleTextStyle: AppStyles.medium20black,
      iconTheme: IconThemeData(color: AppColors.black),
      actionsIconTheme: IconThemeData(color: AppColors.black),
    ),

    // Circular Indecator Theme
    progressIndicatorTheme: ProgressIndicatorThemeData(color: AppColors.black),

    // Elevated Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.black,

        shape: RoundedRectangleBorder(
          side: BorderSide(color: AppColors.black, width: 2),
          borderRadius: BorderRadius.circular(16.r),
        ),
        textStyle: AppStyles.medium20black,
        padding: EdgeInsets.all(18.r),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      border: AppFunctions.buildDecorationBorder(borderColor: AppColors.black),
      enabledBorder: AppFunctions.buildDecorationBorder(
        borderColor: AppColors.black,
      ),
      focusedBorder: AppFunctions.buildDecorationBorder(
        borderColor: AppColors.black,
      ),

      hintStyle: AppStyles.medium20black,

      labelStyle: AppStyles.medium20black,
      iconColor: AppColors.black,
    ),

    textTheme: TextTheme(
      displayLarge: AppStyles.bold20black,
      displayMedium: AppStyles.bold16black,
      bodyLarge: AppStyles.medium20black,
      bodySmall: AppStyles.medium14black,
      titleLarge: AppStyles.medium24black,
      headlineLarge: AppStyles.medium36white,
      headlineMedium: AppStyles.medium24black,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    scaffoldBackgroundColor: AppColors.black,
    primaryColor: AppColors.white,

    // appbar theme
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.transparent,
      centerTitle: true,
      surfaceTintColor: AppColors.transparent,
      titleTextStyle: AppStyles.medium20white,
      iconTheme: IconThemeData(color: AppColors.white),
      actionsIconTheme: IconThemeData(color: AppColors.white),
    ),

    // Circular Indecator Theme
    progressIndicatorTheme: ProgressIndicatorThemeData(color: AppColors.white),

    // Elevated Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.black,
        foregroundColor: AppColors.white,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: AppColors.white, width: 2),
          borderRadius: BorderRadius.circular(16.r),
        ),
        textStyle: AppStyles.medium20white,
        padding: EdgeInsets.all(18.r),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      border: AppFunctions.buildDecorationBorder(borderColor: AppColors.white),
      enabledBorder: AppFunctions.buildDecorationBorder(
        borderColor: AppColors.white,
      ),
      focusedBorder: AppFunctions.buildDecorationBorder(
        borderColor: AppColors.white,
      ),

      hintStyle: AppStyles.medium20white,

      labelStyle: AppStyles.medium20white,
      iconColor: AppColors.white,
    ),

    textTheme: TextTheme(
      displayLarge: AppStyles.bold20white,
      displayMedium: AppStyles.bold16white,
      bodyLarge: AppStyles.medium20white,
      bodySmall: AppStyles.medium14white,
      titleLarge: AppStyles.medium24white,
      headlineLarge: AppStyles.medium36black,
      headlineMedium: AppStyles.medium24white,
    ),
  );
}
