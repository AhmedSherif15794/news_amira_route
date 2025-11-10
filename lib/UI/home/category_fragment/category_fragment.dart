import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_amira_route/UI/home/category_fragment/widgets/category_card.dart';
import 'package:news_amira_route/UI/home/cubit/home_view_model.dart';

class CategoryFragment extends StatelessWidget {
  const CategoryFragment({super.key});
  @override
  Widget build(BuildContext context) {
    var viewModel = BlocProvider.of<HomeViewModel>(context);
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
              itemCount: viewModel.getCategories(context).length,
              separatorBuilder: (context, index) => SizedBox(height: 16.h),
              itemBuilder: (context, index) {
                return InkWell(
                  borderRadius: BorderRadius.circular(24.r),
                  onTap: () {
                    viewModel.onCategoryTap(
                      viewModel.getCategories(context)[index],
                    );
                  },
                  child: CategoryCard(
                    image: viewModel.getCategories(context)[index].image,
                    categoryTitle:
                        viewModel.getCategories(context)[index].title,
                    index: index,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
