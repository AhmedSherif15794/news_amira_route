import 'package:flutter/material.dart';
import 'package:news_amira_route/data/repositories/categories/data_sources/local/category_local_ds.dart';
import 'package:news_amira_route/data/models/category_model.dart';
import 'package:news_amira_route/core/providers/app_theme_provider.dart';
import 'package:news_amira_route/core/utils/app_assets.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CategoryLocalDSImpl implements CategoryLocalDS {
  @override
  List<CategoryModel> getCategories(BuildContext context) {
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
