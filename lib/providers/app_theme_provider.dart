import 'package:flutter/material.dart';
import 'package:news_amira_route/caching/shared_prefs.dart';

class AppThemeProvider extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.dark;

  // change theme
  void changeTheme(ThemeMode theme) {
    if (themeMode == theme) return;
    themeMode = theme;
    if (themeMode == ThemeMode.dark) {
      SharedPrefs.setData("dark_mode", true);
    } else {
      SharedPrefs.setData("dark_mode", false);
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
