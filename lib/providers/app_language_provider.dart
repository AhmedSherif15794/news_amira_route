import 'package:flutter/material.dart';

class AppLanguageProvider extends ChangeNotifier {
  Locale language = Locale("en");

  void changeLanguage(String languageCode) {
    if (languageCode == language.languageCode) {
      return;
    }
    language = Locale(languageCode);
    notifyListeners();
  }

  bool isArabic() {
    return language.languageCode == 'ar';
  }
}
