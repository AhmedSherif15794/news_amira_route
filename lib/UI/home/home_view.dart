import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_amira_route/UI/home/category_details/category_details.dart';
import 'package:news_amira_route/UI/home/category_fragment/category_fragment.dart';
import 'package:news_amira_route/UI/home/drawer/home_drawer.dart';
import 'package:news_amira_route/models/category_model.dart';
import 'package:news_amira_route/utils/app_assets.dart';
import 'package:news_amira_route/utils/app_routes.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            selectedCategory == null
                ? Text(AppLocalizations.of(context)!.home)
                : Text(selectedCategory!.title),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.serachView);
            },
            icon: SvgPicture.asset(
              AppAssets.searchIcon,
              colorFilter: ColorFilter.mode(
                Theme.of(context).primaryColor,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ),

      drawer: HomeDrawer(onGoToHomeTap: onGoToHomeTap),

      body:
          selectedCategory == null
              ? CategoryFragment(onCategoryTap: onCategoryTap)
              : CategoryDetails(categoryModel: selectedCategory!),
    );
  }

  CategoryModel? selectedCategory;

  void onCategoryTap(CategoryModel category) {
    selectedCategory = category;
    setState(() {});
    log(selectedCategory.toString());
  }

  void onGoToHomeTap() {
    selectedCategory = null;
    setState(() {});
  }
}
