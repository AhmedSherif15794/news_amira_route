// ignore_for_file: must_be_immutable
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:news_amira_route/UI/home/home_view.dart';
import 'package:news_amira_route/UI/search/search_view.dart';
import 'package:news_amira_route/core/utils/shared_prefs.dart';
import 'package:news_amira_route/data/models/news_response_model.dart';
import 'package:news_amira_route/data/models/source_response_model.dart';
import 'package:news_amira_route/core/providers/app_language_provider.dart';
import 'package:news_amira_route/core/providers/app_theme_provider.dart';
import 'package:news_amira_route/core/utils/app_routes.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_amira_route/core/utils/app_theme.dart';
import 'package:news_amira_route/core/utils/my_bloc_observer.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  await SharedPrefs.init();
  final savingFolder = await getApplicationDocumentsDirectory();

  Hive.init(savingFolder.path);
  Hive.registerAdapter(SourceResponseModelAdapter());
  Hive.registerAdapter(SourceAdapter());
  Hive.registerAdapter(NewsResponseModelAdapter());
  Hive.registerAdapter(ArticleAdapter());
  Bloc.observer = MyBlocObserver();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AppThemeProvider()),
        ChangeNotifierProvider(create: (context) => AppLanguageProvider()),
      ],

      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var languageProvider = Provider.of<AppLanguageProvider>(context);

    return ScreenUtilInit(
      designSize: Size(411.4, 866.3),
      minTextAdapt: true,
      splitScreenMode: true,
      builder:
          (context, child) => MaterialApp(
            // routes
            routes: {
              AppRoutes.homeView: (context) => HomeView(),
              AppRoutes.serachView: (context) => SearchView(),
            },

            initialRoute: AppRoutes.homeView,

            // localization
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: languageProvider.language,

            // theme
            themeMode: themeProvider.themeMode,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
          ),
    );
  }
}
