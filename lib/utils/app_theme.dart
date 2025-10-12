import 'package:flutter/material.dart';
import 'package:news_amira_route/utils/app_colors.dart';
import 'package:news_amira_route/utils/app_styles.dart';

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
  );
}
