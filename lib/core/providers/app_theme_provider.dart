import 'package:flutter/material.dart';
import 'package:news_amira_route/core/utils/shared_prefs.dart';

class AppThemeProvider extends ChangeNotifier {
  ThemeMode themeMode =
      (SharedPrefs.getData("isdark") ?? true)
          ? ThemeMode.dark
          : ThemeMode.light;

  // change theme
  void changeTheme(ThemeMode theme) {
    if (themeMode == theme) return;
    themeMode = theme;
    if (themeMode == ThemeMode.dark) {
      SharedPrefs.setData("isdark", true);
    } else {
      SharedPrefs.setData("isdark", false);
    }
    notifyListeners();
  }

  // is dark mode?
  bool isDark() {
    if (themeMode == ThemeMode.dark) {
      return true;
    }

    return false;
  }
}
