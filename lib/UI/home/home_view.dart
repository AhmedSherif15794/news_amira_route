import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:news_amira_route/UI/home/category_details/category_details.dart';
import 'package:news_amira_route/UI/home/category_fragment/category_fragment.dart';
import 'package:news_amira_route/providers/app_language_provider.dart';
import 'package:news_amira_route/providers/app_theme_provider.dart';
import 'package:news_amira_route/utils/app_assets.dart';
import 'package:provider/provider.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.home),
        actions: [
          // theme
          InkWell(
            onTap: () {
              log(themeProvider.themeMode.toString());
              themeProvider.changeTheme(
                themeProvider.isDark() ? ThemeMode.light : ThemeMode.dark,
              );
              log(themeProvider.themeMode.toString());
            },
            borderRadius: BorderRadius.circular(64.r),
            child: Padding(
              padding: EdgeInsets.all(8.r),
              child: SvgPicture.asset(
                AppAssets.themeIcon,
                width: 24.w,
                height: 24.h,
                colorFilter: ColorFilter.mode(
                  Theme.of(context).primaryColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),

          //language
          InkWell(
            onTap: () {
              languageProvider.isArabic()
                  ? languageProvider.changeLanguage('en')
                  : languageProvider.changeLanguage('ar');
            },
            borderRadius: BorderRadius.circular(64.r),
            child: Padding(
              padding: EdgeInsets.all(8.r),
              child: SvgPicture.asset(
                AppAssets.languageIcon,
                width: 24.w,
                height: 24.h,
                colorFilter: ColorFilter.mode(
                  Theme.of(context).primaryColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      ),
      body: CategoryFragment(),
    );
  }
}
