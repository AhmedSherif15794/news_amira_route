import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_amira_route/UI/home/category_fragment/widgets/category_card.dart';
import 'package:news_amira_route/models/category_model.dart';
import 'package:news_amira_route/providers/app_theme_provider.dart';
import 'package:provider/provider.dart';

class CategoryFragment extends StatelessWidget {
  const CategoryFragment({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        spacing: 16.h,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // good morning
          Text(
            "${AppLocalizations.of(context)!.good_morning}\n${AppLocalizations.of(context)!.here_is_some_news_for_you}",
            style: Theme.of(context).textTheme.titleLarge,
          ),

          Expanded(
            child: ListView.separated(
              itemCount: CategoryModel.getCategoriesList(context).length,
              separatorBuilder: (context, index) => SizedBox(height: 16.h),
              itemBuilder: (context, index) {
                return CategoryCard(
                  image: CategoryModel.getCategoriesList(context)[index].image,
                  categoryTitle:
                      CategoryModel.getCategoriesList(context)[index].title,
                  index: index,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
