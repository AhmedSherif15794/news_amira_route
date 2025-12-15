import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_amira_route/core/providers/app_language_provider.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class LanguageBottomSheet extends StatelessWidget {
  const LanguageBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      padding: EdgeInsets.all(12.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        spacing: 16.h,
        children: [
          SizedBox(),

          // Arabic
          ElevatedButton(
            onPressed: () {
              languageProvider.changeLanguage('ar');
              Navigator.pop(context);
            },
            child: Text(AppLocalizations.of(context)!.arabic),
          ),

          // English
          ElevatedButton(
            onPressed: () {
              languageProvider.changeLanguage('en');
              Navigator.pop(context);
            },
            child: Text(AppLocalizations.of(context)!.english),
          ),

          // French
          ElevatedButton(
            onPressed: () {
              languageProvider.changeLanguage('fr');
              Navigator.pop(context);
            },
            child: Text(AppLocalizations.of(context)!.french),
          ),

          // Spainsh
          ElevatedButton(
            onPressed: () {
              languageProvider.changeLanguage('es');
              Navigator.pop(context);
            },
            child: Text(AppLocalizations.of(context)!.spanish),
          ),

          // Deutch
          ElevatedButton(
            onPressed: () {
              languageProvider.changeLanguage('de');
              Navigator.pop(context);
            },
            child: Text(AppLocalizations.of(context)!.germany),
          ),

          SizedBox(),
        ],
      ),
    );
  }
}
