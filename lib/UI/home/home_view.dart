import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_amira_route/UI/home/category_details/category_details.dart';
import 'package:news_amira_route/UI/home/category_fragment/category_fragment.dart';
import 'package:news_amira_route/UI/home/cubit/home_states.dart';
import 'package:news_amira_route/UI/home/cubit/home_view_model.dart';
import 'package:news_amira_route/UI/home/drawer/home_drawer.dart';
import 'package:news_amira_route/core/di/di.dart';
import 'package:news_amira_route/core/utils/app_assets.dart';
import 'package:news_amira_route/core/utils/app_routes.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  HomeViewModel viewModel = HomeViewModel(
    categoryRepository: injectCategoryRepositry(),
    sourcesRepository: injectSourcesRepository(),
    newsRepository: injectNewsRepository(),
  );
  @override
  void dispose() {
    viewModel.close();
    viewModel.scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => viewModel,
      child: Scaffold(
        appBar: AppBar(
          title: BlocBuilder<HomeViewModel, HomeStates>(
            builder: (context, state) {
              if (state is CategoryFragmentState) {
                return Text(AppLocalizations.of(context)!.home);
              } else {
                return Text(viewModel.currentCategory!.title);
              }
            },
          ),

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

        drawer: HomeDrawer(),

        body: BlocBuilder<HomeViewModel, HomeStates>(
          builder: (context, state) {
            if (state is CategoryFragmentState) {
              return CategoryFragment();
            } else {
              return CategoryDetails();
            }
          },
        ),
      ),
    );
  }
}
