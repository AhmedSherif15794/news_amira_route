import 'package:flutter/material.dart';
import 'package:news_amira_route/core/utils/shared_prefs.dart';

class AppLanguageProvider extends ChangeNotifier {
  // final String _langCode = SharedPrefs.getData("langcode") ?? 'en';
  Locale language = Locale(SharedPrefs.getData("langcode") ?? 'en');

  void changeLanguage(String languageCode) async {
    if (languageCode == language.languageCode) {
      return;
    }
    language = Locale(languageCode);
    await SharedPrefs.setData("langcode", languageCode);
    notifyListeners();
  }

  bool isArabic() {
    return language.languageCode == 'ar';
  }
}
