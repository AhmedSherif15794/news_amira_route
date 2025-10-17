import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_amira_route/providers/app_theme_provider.dart';
import 'package:news_amira_route/utils/app_assets.dart';
import 'package:provider/provider.dart';

class CategoryModel {
  final String id;
  final String title;
  final String image;

  CategoryModel({required this.id, required this.title, required this.image});
  /*  id
business  entertainment  general  health  science  sports  technology
  */
  static List<CategoryModel> getCategoriesList(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context, listen: false);

    return [
      // general
      CategoryModel(
        id: "general",
        title: AppLocalizations.of(context)!.general,
        image:
            themeProvider.isDark()
                ? AppAssets.generalCategoryDark
                : AppAssets.generalCategoryLight,
      ),
      // business
      CategoryModel(
        id: "business",
        title: AppLocalizations.of(context)!.business,
        image:
            themeProvider.isDark()
                ? AppAssets.businessCategoryDark
                : AppAssets.businessCategoryLight,
      ),
      // sports
      CategoryModel(
        id: "sports",
        title: AppLocalizations.of(context)!.sports,
        image:
            themeProvider.isDark()
                ? AppAssets.sportsCategoryDark
                : AppAssets.sportsCategoryLight,
      ),
      // technology
      CategoryModel(
        id: "technology",
        title: AppLocalizations.of(context)!.technology,
        image:
            themeProvider.isDark()
                ? AppAssets.technologyCategoryDark
                : AppAssets.technologyCategoryLight,
      ),

      // science
      CategoryModel(
        id: "science",
        title: AppLocalizations.of(context)!.science,
        image:
            themeProvider.isDark()
                ? AppAssets.scienceCategoryDark
                : AppAssets.scienceCategoryLight,
      ),

      // health
      CategoryModel(
        id: "health",
        title: AppLocalizations.of(context)!.health,
        image:
            themeProvider.isDark()
                ? AppAssets.healthCategoryDark
                : AppAssets.healthCategoryLight,
      ),
      // entertainment
      CategoryModel(
        id: "entertainment",
        title: AppLocalizations.of(context)!.entertainment,
        image:
            themeProvider.isDark()
                ? AppAssets.entertainmentCategoryDark
                : AppAssets.entertainmentCategoryLight,
      ),
    ];
  }
}
