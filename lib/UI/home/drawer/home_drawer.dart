import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_amira_route/UI/home/cubit/home_view_model.dart';
import 'package:news_amira_route/UI/home/drawer/widgets/language_bottom_sheet.dart';
import 'package:news_amira_route/UI/home/drawer/widgets/theme_bottomsheet.dart';
import 'package:news_amira_route/core/providers/app_language_provider.dart';
import 'package:news_amira_route/core/providers/app_theme_provider.dart';
import 'package:news_amira_route/core/utils/app_assets.dart';
import 'package:news_amira_route/core/utils/app_styles.dart';
import 'package:provider/provider.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var homeViewModel = BlocProvider.of<HomeViewModel>(context);
    return Drawer(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      child: Column(
        spacing: 24.h,
        children: [
          // News App
          Container(
            alignment: Alignment.center,
            height: 160.h,
            width: double.infinity,
            color: Theme.of(context).primaryColor,
            child: Text(
              AppLocalizations.of(context)!.news_app,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).scaffoldBackgroundColor,
              ),
            ),
          ),

          // go to home,theme and language
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              spacing: 18.h,
              children: [
                // go to home
                GestureDetector(
                  onTap: () {
                    // go to home
                    homeViewModel.onHomeTap();
                    Navigator.pop(context);
                  },
                  child: Row(
                    spacing: 16.w,
                    children: [
                      // home icon
                      SvgPicture.asset(
                        AppAssets.homeIcon,
                        width: 26.w,
                        height: 26.h,
                        colorFilter: ColorFilter.mode(
                          Theme.of(context).primaryColor,
                          BlendMode.srcIn,
                        ),
                      ),

                      // go to home
                      Text(
                        AppLocalizations.of(context)!.go_to_home,
                        style: AppStyles.bold20black.copyWith(
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),

                // divider
                Divider(color: Theme.of(context).primaryColor, thickness: 2),

                // theme
                Column(
                  spacing: 16.h,
                  children: [
                    // theme
                    Row(
                      spacing: 16.w,
                      children: [
                        // theme icon
                        SvgPicture.asset(
                          AppAssets.themeIcon,
                          width: 24.w,
                          height: 24.h,
                          colorFilter: ColorFilter.mode(
                            Theme.of(context).primaryColor,
                            BlendMode.srcIn,
                          ),
                        ),

                        // theme
                        Text(
                          AppLocalizations.of(context)!.theme,
                          style: AppStyles.bold20black.copyWith(
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ],
                    ),

                    //  choose theme
                    ElevatedButton(
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) => ThemeBottomSheet(),
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Theme mode
                          Text(
                            themeProvider.isDark()
                                ? AppLocalizations.of(context)!.dark
                                : AppLocalizations.of(context)!.light,
                          ),

                          SvgPicture.asset(
                            AppAssets.dropMenuIcon,
                            width: 12.w,
                            height: 12.h,
                            colorFilter: ColorFilter.mode(
                              Theme.of(context).primaryColor,
                              BlendMode.srcIn,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                // divider
                Divider(color: Theme.of(context).primaryColor, thickness: 2),

                // language
                Column(
                  spacing: 16.h,
                  children: [
                    // language
                    Row(
                      spacing: 16.w,
                      children: [
                        // language icon
                        SvgPicture.asset(
                          AppAssets.languageIcon,
                          width: 24.w,
                          height: 24.h,
                          colorFilter: ColorFilter.mode(
                            Theme.of(context).primaryColor,
                            BlendMode.srcIn,
                          ),
                        ),

                        // language
                        Text(
                          AppLocalizations.of(context)!.language,
                          style: AppStyles.bold20black.copyWith(
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                      ],
                    ),

                    //  choose language
                    ElevatedButton(
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) => LanguageBottomSheet(),
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // language mode
                          Text(
                            languageProvider.language == Locale('en')
                                ? AppLocalizations.of(context)!.english
                                : languageProvider.language == Locale('fr')
                                ? AppLocalizations.of(context)!.french
                                : languageProvider.language == Locale('es')
                                ? AppLocalizations.of(context)!.spanish
                                : languageProvider.language == Locale('de')
                                ? AppLocalizations.of(context)!.germany
                                : AppLocalizations.of(context)!.arabic,
                          ),
                          // drop menu icon
                          SvgPicture.asset(
                            AppAssets.dropMenuIcon,
                            width: 12.w,
                            height: 12.h,
                            colorFilter: ColorFilter.mode(
                              Theme.of(context).primaryColor,
                              BlendMode.srcIn,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
